From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Wed, 26 Jun 2024 21:49:45 +0000
Message-ID: <313420.rc1655563345@nixpkgs.nixlore.dev>
In-Reply-To: <313420.rc1655407008@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev> <313420.rc1655407008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#discussion_r1655563345
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -40,8 +40,6 @@ assert x11Support -> xclip != null;
>  assert waylandSupport -> wl-clipboard != null;

I've removed the assertions and squashed the commits.
