From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal-ui-server: init at 2.43.2
Date: Tue, 24 Jun 2025 17:01:56 +0000
Message-ID: <411164.rc2164503380@nixpkgs.nixlore.dev>
In-Reply-To: <411164.rc2161177137@nixpkgs.nixlore.dev>
References: <411164@nixpkgs.nixlore.dev> <411164.rc2161177137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411164#discussion_r2164503380
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/temporalio/ui-server";
> +    description = "Golang Server for Temporal Web UI";
> +    longDescription = ''
> +      The Temporal Web UI provides users with Workflow Execution state and metadata
> +      for debugging purposes. This golang server provides a binary that you can run
> +      to serve the compiled temporal ui (https://github.com/temporalio/ui).

The compiled UI is actually packed in the binary, so we do not have to package the UI separately.
