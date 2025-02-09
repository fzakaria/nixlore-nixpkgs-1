From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 09 Feb 2025 10:09:51 +0000
Message-ID: <355847.c2646159627@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2646159627
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that also happens, is GHA being flaky in a shard-dependent way where changing the commit hash rerolls the dice; typically this case doesn't look like your example, though. But maybe they have found new ways to be flaky.
