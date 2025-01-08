From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chntpw: patch to build with gcc14
Date: Wed, 08 Jan 2025 18:28:40 +0000
Message-ID: <370154.c2578347821@nixpkgs.nixlore.dev>
In-Reply-To: <370154@nixpkgs.nixlore.dev>
References: <370154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370154#issuecomment-2578347821
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/6l7c73vlbhzzlrs186gdpg35c9aaygq4-17_hexdump-pointer-type.patch.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/6l7c73vlbhzzlrs186gdpg35c9aaygq4-17_hexdump-pointer-type.patch.drv':
        likely URL: https://git.launchpad.net/ubuntu/+source/chntpw/plain/debian/patches/17_hexdump-pointer-type.patch?id=aed501c87499f403293e7b9f505277567c2f3b52
         specified: sha256-QHaTNYIyouPSGRjoNsLdfWM0YJCjnIS3+9Cq4MAZWss=
            got:    sha256-ir9LFl8FJq141OwF5SbyVMtjQ1kTMH1NXlHl0XZq7m8=
error: 1 dependencies of derivation '/nix/store/8wv28p3nvdl8nj8jqjjk4f59piva0j73-chntpw-140201.drv' failed to build
```
