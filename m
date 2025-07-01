From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Tue, 01 Jul 2025 10:06:07 +0000
Message-ID: <421104.rc2177096366@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2177096366
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -50,99 +52,102 @@ This section describes in some detail how changes can be made and proposed with
>     git switch --create update-hello upstream/master
>     ```
>  
> -   To avoid having to download and build potentially many derivations, at the expense of using a potentially outdated version, you can base the branch off a specific [Git commit](https://www.git-scm.com/docs/gitglossary#def_commit) instead:
> +   To avoid potentially having to download and build many derivations, but at the expense of using an outdated version, you can base off a specific [Git commit](https://www.git-scm.com/docs/gitglossary#def_commit) instead:

Should we drop "but at the expense of using an outdated version" entirely? It disrupts the flow of the sentence.

Alternatively, it could be a separate note/warning/caution/bullet?

Also: I'm not _convinced_ that "base off a" is grammatically correct. Should it be "base off of a" or "base on a"? Not important, because "base off a" is perfectly understandable regardless.
