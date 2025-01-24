From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Fri, 24 Jan 2025 13:57:05 +0000
Message-ID: <376344.c2612591668@nixpkgs.nixlore.dev>
In-Reply-To: <376344@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#issuecomment-2612591668
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nbraud thanks for the reply. I'll consider adding the automation and the possibility to maintain the package (my knowledge of Nix is next to zero).

Since this project has regular releases on GitHub, adding an update script should be as easy as adding
```
passthru.updateScript = nix-update-script { };
```
