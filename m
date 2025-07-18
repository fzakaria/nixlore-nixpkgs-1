From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Fri, 18 Jul 2025 22:53:09 +0000
Message-ID: <425068.c3091200207@nixpkgs.nixlore.dev>
In-Reply-To: <425068@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#issuecomment-3091200207
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did nixpkgs-ci add the backport label automatically?

The pr touches files in `ci/`.

IIUC, all changes to `ci/` and `.github/` are (almost?) always backported to _a)_ ensure things stay in sync and _b)_ make future backports easier.
