From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: init at 0.1.0
Date: Sun, 12 Jan 2025 22:15:23 +0000
Message-ID: <373289.c2585938717@nixpkgs.nixlore.dev>
In-Reply-To: <373289@nixpkgs.nixlore.dev>
References: <373289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373289#issuecomment-2585938717
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to generate deps.nix with https://github.com/nix-community/zon2nix/pull/22

Still not able to build on Linux:

https://github.com/user-attachments/assets/b21d7b90-047a-4ed5-b79d-841a3a1f2a0c

Setting `meta.platforms` to darwin as it's also the only platform that has official releases: https://github.com/kubkon/bold/releases/tag/v0.1.0
