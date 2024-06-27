From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Direnv support
Date: Thu, 27 Jun 2024 07:43:09 +0000
Message-ID: <322650.rc1656630407@nixpkgs.nixlore.dev>
In-Reply-To: <322650.rc1656627101@nixpkgs.nixlore.dev>
References: <322650@nixpkgs.nixlore.dev> <322650.rc1656627101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322650#discussion_r1656630407
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.envrc b/.envrc
> @@ -0,0 +1 @@
> +use nix

And in .envrc.private people than can do things like:

```
export GITHUB_TOKEN=$(rbw get gitlab.com-token)
```

or whatever they like to also add to their nixpkgs development workflow.

We would than add .envrc.private to .gitignore.
