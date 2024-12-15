From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashrun2: init at 0.2.6
Date: Sun, 15 Dec 2024 18:32:41 +0000
Message-ID: <364952.rc1885801192@nixpkgs.nixlore.dev>
In-Reply-To: <364952.rc1884652740@nixpkgs.nixlore.dev>
References: <364952@nixpkgs.nixlore.dev> <364952.rc1884652740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364952#discussion_r1885801192
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5860,6 +5860,12 @@
>      githubId = 57304299;
>      keys = [ { fingerprint = "33CD 5C0A 673C C54D 661E  5E4C 0DB5 361B EEE5 30AB"; } ];
>    };
> +  dopplerian = {

Yes, you can just start again and remake
- save the files somewher
- `git checkout --hard HEAD^` would eliminate those commits
- add the files one by one, remaking commits
- force push
