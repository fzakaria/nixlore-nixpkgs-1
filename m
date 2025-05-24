From: "LaPingvino" <LaPingvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolt-workbench: init at 0.3.20
Date: Sat, 24 May 2025 05:13:21 +0000
Message-ID: <410265.rc2105709177@nixpkgs.nixlore.dev>
In-Reply-To: <410265.rc2105698536@nixpkgs.nixlore.dev>
References: <410265@nixpkgs.nixlore.dev> <410265.rc2105698536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410265#discussion_r2105709177
X-GitHub-Login: LaPingvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolt-workbench/package.nix b/pkgs/by-name/do/dolt-workbench/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  # vscode likes to kill the parent so that the
> +  # gui application isn't attached to the terminal session
> +  dieWithParent = false;
> +
> +  meta = {
> +    description = "A web-based UI for Dolt databases";

Corrected
