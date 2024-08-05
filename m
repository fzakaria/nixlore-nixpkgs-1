From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs: init at 1.0.7
Date: Mon, 05 Aug 2024 03:37:48 +0000
Message-ID: <330745.c2268109528@nixpkgs.nixlore.dev>
In-Reply-To: <330745@nixpkgs.nixlore.dev>
References: <330745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330745#issuecomment-2268109528
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Nixpkgs is fairly particular about commit messages, you are going to need to squash & rebase these changes into the following two commits:
1. `maintainers: add jhollowe` (just add yourself to the maintainers list)
2. `hamrs: init at 1.0.7` (add the new package and specify yourself as a maintainer of it)
