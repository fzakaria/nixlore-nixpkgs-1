From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textlsp: init at 0.3.2
Date: Fri, 07 Feb 2025 23:20:38 +0000
Message-ID: <380099.rc1947314429@nixpkgs.nixlore.dev>
In-Reply-To: <380099.rc1947263749@nixpkgs.nixlore.dev>
References: <380099@nixpkgs.nixlore.dev> <380099.rc1947263749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380099#discussion_r1947314429
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textlsp/package.nix b/pkgs/by-name/te/textlsp/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sortedcontainers
> +    langdetect
> +    ollama
> +  ];
> +
> +  meta = {
> +    description = "Language server for text spell and grammar check with various tools";
> +    homepage = "https://github.com/hangyav/textLSP/tree/main";

@justDeeevin https://github.com/hangyav/textLSP/releases/tag/v0.3.2/CHANGELOG.md
