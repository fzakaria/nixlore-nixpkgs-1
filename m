From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pyliblo and carla
Date: Sun, 05 Jan 2025 01:30:40 +0000
Message-ID: <371025.c2571463294@nixpkgs.nixlore.dev>
In-Reply-To: <371025@nixpkgs.nixlore.dev>
References: <371025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371025#issuecomment-2571463294
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few packages are still relying on it, so i believe it is better to fix the build issue as it is fairly trivial. A library without new contribution may not indicate that it is dead, and it seems to be used enough for multiple people to report it not building
