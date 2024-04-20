From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: fix hash
Date: Sat, 20 Apr 2024 19:39:49 +0000
Message-ID: <305578.c2067764692@nixpkgs.nixlore.dev>
In-Reply-To: <305578@nixpkgs.nixlore.dev>
References: <305578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305578#issuecomment-2067764692
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/106709944/20db74d4-c883-48d9-a469-f87c9d0db9bc)

they overwrote the existing tag (so @aktaboot you probably did get it right). we did take the update before the Github "release" was made, maybe they missed a step in their release process and thought nobody was using the tag yet and that it could be fixed silently. idk.

they've got a Discord channel if anyone with an account wants to dive deeper: <https://github.com/hickory-dns/hickory-dns?tab=readme-ov-file#community>
