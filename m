From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain-community: 0.0.33 -> 0.0.34, python312Packages.anthropic: 0.19.1 -> 0.25.6, python312Packages.langsmith: 0.1.48 -> 0.1.51, python312Packages.instructor: 0.6.8 -> 1.2.3
Date: Tue, 30 Apr 2024 14:45:57 +0000
Message-ID: <307684.rc1584957854@nixpkgs.nixlore.dev>
In-Reply-To: <307684.rc1582844269@nixpkgs.nixlore.dev>
References: <307684@nixpkgs.nixlore.dev> <307684.rc1582844269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307684#discussion_r1584957854
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shell-gpt/package.nix b/pkgs/by-name/sh/shell-gpt/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    instructor
> +  ];
> +
> +  # Tests want to read the OpenAI API key from stdin
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };
> +

Thanks, removed.
