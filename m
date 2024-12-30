From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Mon, 30 Dec 2024 08:34:16 +0000
Message-ID: <342082.c2565171615@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2565171615
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps I can disable LVM in stage 1?

well, if you can patch the nix derivation for stage 1 and the shell script for it, then probably yes. i personally lack the skills needed for it, so i just disabled swap like somebody above did, and that reduced the delay significantly
