From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MissionCenter Flatpak: Call to Gatherer Ping method failed
Date: Sat, 28 Feb 2026 05:32:38 +0000
Message-ID: <349957.c3976434995@nixpkgs.nixlore.dev>
In-Reply-To: <349957@nixpkgs.nixlore.dev>
References: <349957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349957#issuecomment-3976434995
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Enable nix-ld like this

Does the program spawn the gatherer daemon outside the sandbox? If not, do you have any idea why doesnt it work without `nix-ld`?
