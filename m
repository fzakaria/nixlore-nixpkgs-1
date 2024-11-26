From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Tue, 26 Nov 2024 08:55:21 +0000
Message-ID: <359102.rc1858070598@nixpkgs.nixlore.dev>
In-Reply-To: <359102.patch.2edabc63ec92@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev> <359102.patch.2edabc63ec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#discussion_r1858070598
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1,68 +1,68 @@
> [...]
> -     # Required
> -     name = "Your name";
> +  ```nix
> +  handle = {
> +    # Required
> +    name = "Your name";
>  
> -     # Optional, but at least one of email, matrix or githubId must be given

Please do not reformat the maintainers list, you should only be adding yourself, not altering other parts of it
