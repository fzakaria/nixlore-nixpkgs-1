From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: pull CheckFunc fix from upstream
Date: Mon, 06 Jan 2025 09:28:30 +0000
Message-ID: <371161.r2531731036@nixpkgs.nixlore.dev>
In-Reply-To: <371161@nixpkgs.nixlore.dev>
References: <371161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371161#pullrequestreview-2531731036
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I get the following error:

```
error: hash mismatch in fixed-output derivation '/nix/store/drvai16dkb1lkkxrgcazpray8l9i9raz-f0ca57ec907f7199e3670038d60b4702d1e1d8e2.patch.drv':
         specified: sha256-Z1q7MdBxMEYtfYhfdjYIBZK64zEhvvd8V2S+Jvp0naw=
            got:    sha256-715X+R2BcQIaUV76hoO+EXPfNheOfw4OIHsqSoruIUI=
```
