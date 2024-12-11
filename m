From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building an ISO from a flake doesn't ensure that experimental-feature flakes is enabled, so `<nixpkgs>` does not evaluate
Date: Wed, 11 Dec 2024 20:11:54 +0000
Message-ID: <292465.c2537012255@nixpkgs.nixlore.dev>
In-Reply-To: <292465@nixpkgs.nixlore.dev>
References: <292465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292465#issuecomment-2537012255
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm just ran into this issue today. I wonder if we should automatically enable flakes in the resulting configuration, or if we should detect whether or not to do the `NIX_PATH` thing in the first place based on whether flakes will be enabled in the resulting system.
