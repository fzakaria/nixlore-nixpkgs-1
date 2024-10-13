From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixedit: init at 1.0.0
Date: Sun, 13 Oct 2024 17:49:22 +0000
Message-ID: <348231.rc1798470681@nixpkgs.nixlore.dev>
In-Reply-To: <348231.patch.bb9cf5f8379e@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev> <348231.patch.bb9cf5f8379e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231#discussion_r1798470681
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    owner = "fndov";
> +    repo = "nixedit";
> +    rev = "main";
> +    sha256 = "1hmda40xcqdb5akbbafyhhkhnarn677fjvd264ki5pbz71lmlbfl";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgs.makeWrapper

Remove the `pkgs.` prefix everywhere and pass them as top level arguments.
