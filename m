From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.file: init at 0.13.0
Date: Fri, 07 Feb 2025 23:53:15 +0000
Message-ID: <350416.rc1947334070@nixpkgs.nixlore.dev>
In-Reply-To: <350416.patch.e6e01142e2a2@nixpkgs.nixlore.dev>
References: <350416@nixpkgs.nixlore.dev> <350416.patch.e6e01142e2a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350416#discussion_r1947334070
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/file.nix b/pkgs/shells/nushell/plugins/file.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cargo test
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A nushell plugin that will inspect a file and return information based on it's magic number.";
> +    mainProgram = "nu_plugin_file";

add changelog
