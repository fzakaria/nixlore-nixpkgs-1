From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pass: add tail extension
Date: Tue, 02 Jul 2024 12:03:18 +0000
Message-ID: <322735.rc1662394622@nixpkgs.nixlore.dev>
In-Reply-To: <322735.rc1661921713@nixpkgs.nixlore.dev>
References: <322735@nixpkgs.nixlore.dev> <322735.rc1661921713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322735#discussion_r1662394622
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  buildInputs = [ ];
> +
> +  dontBuild = true;
> +
> +  installFlags = [
> +    "PREFIX=$(out)"

`dontBuild = true;` is fine, it's more the `PREFIX=$(out)`, have you tried building this without it?
