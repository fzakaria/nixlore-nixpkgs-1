From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: rm broken tests with cudaSupport
Date: Thu, 20 Feb 2025 12:45:17 +0000
Message-ID: <382920.c2671393479@nixpkgs.nixlore.dev>
In-Reply-To: <382920@nixpkgs.nixlore.dev>
References: <382920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382920#issuecomment-2671393479
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get

```
error: attribute 'cudaSupport' missing
       at /nix/store/8nb5z8dq0iqf71w2jr8vpb2gmyp8iqdc-source/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix:118:34:
          117|     "test_long_img"
          118|   ] ++ lib.optionals onnxruntime.cudaSupport [
             |                                  ^
          119|     # segfault when built with cuda support but GPU is not availaible in build environment
```
