From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Thu, 03 Apr 2025 08:29:55 +0000
Message-ID: <395109.c2774881825@nixpkgs.nixlore.dev>
In-Reply-To: <395109@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#issuecomment-2774881825
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's okay. Fortunately for us, formatting is now done across all of the repository's code. To do this, you must:

```shellSession
$ git fetch upstream
$ git rebase upstream/master
$ nix fmt
```

Then everything will be formatted properly. You can then do a [git reset](https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022647042) and create new commits.
