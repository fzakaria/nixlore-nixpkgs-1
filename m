From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: merge-bot requires authoring by r-ryantm or a committer
Date: Tue, 24 Jun 2025 23:17:50 +0000
Message-ID: <416359.rc2165119674@nixpkgs.nixlore.dev>
In-Reply-To: <416359.patch.9b0f8f81860f@nixpkgs.nixlore.dev>
References: <416359@nixpkgs.nixlore.dev> <416359.patch.9b0f8f81860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416359#discussion_r2165119674
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -313,7 +313,7 @@ Container system, boot system and library changes are some examples of the pull
>  
>  To streamline automated updates, leverage the nixpkgs-merge-bot by simply commenting `@NixOS/nixpkgs-merge-bot merge`. The bot will verify if the following conditions are met, refusing to merge otherwise:
>  
> -- the PR author should be @r-ryantm;
> +- the PR author should be @r-ryantm or a nixpkgs committer;

```suggestion
- the PR author should be @r-ryantm or a Nixpkgs committer;
```
