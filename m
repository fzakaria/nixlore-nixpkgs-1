From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: init at 2.43.2
Date: Mon, 23 Jun 2025 09:44:02 +0000
Message-ID: <411164.rc2161177702@nixpkgs.nixlore.dev>
In-Reply-To: <411164.patch.5fc1ba194381@nixpkgs.nixlore.dev>
References: <411164@nixpkgs.nixlore.dev> <411164.patch.5fc1ba194381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411164#discussion_r2161177702
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    homepage = "https://github.com/temporalio/ui-server";
> +    description = "Golang Server for Temporal Web UI";
> +    longDescription = ''
> +      The Temporal Web UI provides users with Workflow Execution state and metadata
> +      for debugging purposes. This golang server provides a binary that you can run
> +      to serve the compiled temporal ui (https://github.com/temporalio/ui).
> +    '';
> +    mainProgram = "server";

The name is too generic. Try to change it in `postInstall` with `mv`.
