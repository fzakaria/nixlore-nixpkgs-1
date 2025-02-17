From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.file: init at 0.13.0
Date: Mon, 17 Feb 2025 14:30:00 +0000
Message-ID: <350416.rc1958333465@nixpkgs.nixlore.dev>
In-Reply-To: <350416.rc1947334070@nixpkgs.nixlore.dev>
References: <350416@nixpkgs.nixlore.dev> <350416.rc1947334070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350416#discussion_r1958333465
X-GitHub-Login: mgttlinger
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

Where did you see the changelog to reference?
