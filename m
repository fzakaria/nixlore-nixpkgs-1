From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Sun, 31 Mar 2024 04:34:58 +0000
Message-ID: <299986.rc1545541180@nixpkgs.nixlore.dev>
In-Reply-To: <299986.patch.b4730c14dfee@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev> <299986.patch.b4730c14dfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#discussion_r1545541180
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/kernel.nix b/lib/kernel.nix
> @@ -16,9 +16,16 @@ in
> [...]
> +
> +
> +    # Inputs
> +
> +    `version`
> +
> +    : 1\. Function argument
> +  */

This one seems like an implementation comment. What do you think about reverting it to normal comments?
