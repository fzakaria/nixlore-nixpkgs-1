From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle: init-deps.gradle should be dropped on favor of `--write-verification-metadata`
Date: Sat, 15 Feb 2025 03:19:21 +0000
Message-ID: <381969.c2660690291@nixpkgs.nixlore.dev>
In-Reply-To: <381969@nixpkgs.nixlore.dev>
References: <381969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381969#issuecomment-2660690291
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds fair, *as long as* no projects in-tree rely on it for cross platform support. Additionally, it should run the `gradleCheckTask` since that may have its own dependencies.
