From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow-editor: init at 0.2.1
Date: Wed, 25 Dec 2024 10:00:42 +0000
Message-ID: <367866.rc1897243726@nixpkgs.nixlore.dev>
In-Reply-To: <367866.rc1897077541@nixpkgs.nixlore.dev>
References: <367866@nixpkgs.nixlore.dev> <367866.rc1897077541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367866#discussion_r1897243726
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-editor/package.nix b/pkgs/by-name/fl/flow-editor/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  env.VERSION = finalAttrs.version;
> +
> +  meta = {
> +    description = "Programmer's text editor";
> +    homepage = "https://github.com/neurocyte/flow";
> +    changelog = "https://github.com/neurocyte/flow/releases/tag/${finalAttrs.src.tag}";

Updated
