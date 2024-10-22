From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs/importNpmLock: init source overrides option
Date: Tue, 22 Oct 2024 09:38:32 +0000
Message-ID: <338973.c2428788487@nixpkgs.nixlore.dev>
In-Reply-To: <338973@nixpkgs.nixlore.dev>
References: <338973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338973#issuecomment-2428788487
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Could you continue the review of this PR? I use this already in some of my own projects.

Sometimes it is necessary to manual realize the symlink of the overriden dependency in node_modules in `preBuild`
