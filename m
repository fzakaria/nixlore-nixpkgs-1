From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] bookstack: 24.05.3 -> 24.05.4
Date: Sat, 07 Sep 2024 14:48:44 +0000
Message-ID: <339492.c2335321583@nixpkgs.nixlore.dev>
In-Reply-To: <339492@nixpkgs.nixlore.dev>
References: <339492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339492#issuecomment-2335321583
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cherry-pick weirdness here is because somehow the stable branch ended up with 24.05.3 while master remained on 24.05.2. I would probably just remove the cherry-pick line from the commit message as it's just not closely related enough.
