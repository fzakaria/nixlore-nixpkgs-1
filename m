From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: Node.js version mismatch
Date: Mon, 01 Apr 2024 18:54:46 +0000
Message-ID: <300762.c2030356806@nixpkgs.nixlore.dev>
In-Reply-To: <300762@nixpkgs.nixlore.dev>
References: <300762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300762#issuecomment-2030356806
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nix-info --run "nix-info -m"` shows that your system is still on 23.05, which is unsupported.

Try upgrading to 23.11, which has Logseq 0.10.6
