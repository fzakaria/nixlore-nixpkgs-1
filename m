From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.13.0-3.24577.4 -> 4.13.0-3.25051.1
Date: Fri, 10 Jan 2025 13:21:11 +0000
Message-ID: <372476.c2582701775@nixpkgs.nixlore.dev>
In-Reply-To: <372476@nixpkgs.nixlore.dev>
References: <372476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372476#issuecomment-2582701775
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI in one of the previous updates I was able to override `NetRoslynBuildHostNetCoreVersion` by setting it to `net8`.
The dependency on `net6` was removed but unfortunately, the build failed after that so I needed to revert this commit.
