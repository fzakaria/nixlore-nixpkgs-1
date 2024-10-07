From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 23:39:30 +0000
Message-ID: <336261.rc1791005938@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1790322625@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1790322625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1791005938
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/devBranches.txt b/ci/request-reviews/devBranches.txt
> @@ -0,0 +1,5 @@
> +master

It's directly passed as arguments to `git branch --list`, so unfortunately not without extra processing, but that could be implemented, I'll give it a try
