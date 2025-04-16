From: "Skythrew" <Skythrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: migrate to the new meson build system
Date: Wed, 16 Apr 2025 18:10:58 +0000
Message-ID: <399190.c2810345589@nixpkgs.nixlore.dev>
In-Reply-To: <399190@nixpkgs.nixlore.dev>
References: <399190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399190#issuecomment-2810345589
X-GitHub-Login: Skythrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the Makefile in the patchPhase wasn't enough for Nix to detect the meson build system to configure the build properly. That's why I added the manual build commands.
