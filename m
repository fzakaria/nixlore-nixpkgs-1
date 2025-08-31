From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] procfd: init at 1.1.0
Date: Sun, 31 Aug 2025 14:07:13 +0000
Message-ID: <423769.rc2312476693@nixpkgs.nixlore.dev>
In-Reply-To: <423769.rc2312475234@nixpkgs.nixlore.dev>
References: <423769@nixpkgs.nixlore.dev> <423769.rc2312475234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423769#discussion_r2312476693
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/procfd/package.nix b/pkgs/by-name/pr/procfd/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "deshaw";
> +    repo = "procfd";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-M2VFy7WqvoxgzEpS0qd7nGLRt2pKGZlfU9uUHlwDC7Y=";
> +  };
> +
> +  cargoHash = "sha256-YmUzcJ8SM3iwjeDZXWBrDcT793ZyF6QdwxuYDh69xZw=";
> +

Is it fine to skip setting `versionCheckProgramArg` as it defaults to `--help` and then `--version` anyway? (I dislike the verbosity here)
