From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Mon, 30 Dec 2024 08:57:59 +0000
Message-ID: <368091.c2565199943@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2565199943
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to fix the build with this commit: [bendlas@a468e26](https://github.com/bendlas/nixpkgs/commit/a468e26caae2de75d7d7b15de30f2a146b7c5b0e)

And I can fix the build with the commit in this PR - just changing a bash comment. Thus, I'm not sure whether the removal of references is really necessary here or fixing the actual issue.
