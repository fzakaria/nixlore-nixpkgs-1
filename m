From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: fix build failure because of wrong icon path
Date: Fri, 01 Nov 2024 15:26:18 +0000
Message-ID: <352749.c2452067965@nixpkgs.nixlore.dev>
In-Reply-To: <352749@nixpkgs.nixlore.dev>
References: <352749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352749#issuecomment-2452067965
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not needed, because ofborg will rebase itself to master before testing, so does nixpkgs-review

Yeah just wanted to clarify why it did not build for me at first :)
(I use `nom build github:nixos/nixpkgs/<pr-commit>#ente-auth` instead of nixpkgs-review)
