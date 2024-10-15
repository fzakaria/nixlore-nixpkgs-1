From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-initrd: add missing kmod-blacklist src
Date: Tue, 15 Oct 2024 18:30:10 +0000
Message-ID: <348505.c2414730212@nixpkgs.nixlore.dev>
In-Reply-To: <348505@nixpkgs.nixlore.dev>
References: <348505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348505#issuecomment-2414730212
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoa. I wonder how that happened. We should probably take this opportunity to review that perl oneliner. I have no idea what good it's doing, and it appears to be an unexplained relic from 10 years ago 0aa2c1dc46779a3df6c4e02d3fae39b0de297be8
