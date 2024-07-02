From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmpi: init at 1.0.0
Date: Tue, 02 Jul 2024 16:10:32 +0000
Message-ID: <323875.c2203711659@nixpkgs.nixlore.dev>
In-Reply-To: <323875@nixpkgs.nixlore.dev>
References: <323875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323875#issuecomment-2203711659
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. I can test this in a bit. I did try testing on my `x86_64-darwin` machine first and noticed that `reptyr` does not support that platform -- might be worth inheriting `reptyr`'s `platforms` (assuming that's the most restrictive dependency of this derivation). If you do make that change, you could tweak the commit message since the version is no longer `1.0.0`.

At any rate, I'll be at my linux laptop soon to make sure it builds for me so I can give it a 👍.
