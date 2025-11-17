From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 17 Nov 2025 12:28:04 +0000
Message-ID: <412668.rc2533884976@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2462979107@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2462979107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2533884976
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/librechat.nix b/nixos/tests/librechat.nix
> @@ -0,0 +1,30 @@
> +{
> +  name = "librechat";
> +
> +  nodes.machine = {
> +    # Run this test with NIXPKGS_ALLOW_UNFREE=1

Interesting, after a rebase it worked for me. Maybe previously the whole name had to be specified and not just pname (so `mongodb` -> `mongodb-7.0.16`).

After https://github.com/NixOS/nixpkgs/pull/460384, we shouldn't specify it in modules' tests.
