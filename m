From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update to latest
Date: Sat, 08 Feb 2025 17:33:46 +0000
Message-ID: <378083.c2645865916@nixpkgs.nixlore.dev>
In-Reply-To: <378083@nixpkgs.nixlore.dev>
References: <378083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378083#issuecomment-2645865916
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would fix a hash mismatch in unstable:

```
error: hash mismatch in fixed-output derivation '/nix/store/zsfxdbsw1grq8hyvkhhw75yfbndxygac-platform-35_r02.zip.drv':
        likely URL: https://dl.google.com/android/repository/platform-35_r02.zip
         specified: sha1-KgsGocibUqPXDOXUBVSwlMHB0Kw=
            got:    sha1-C7VgqQp6LL0N2DSCJNUYtjj+eUk=
```
