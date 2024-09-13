From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/minimal: drop noXLibs
Date: Fri, 13 Sep 2024 22:44:26 +0000
Message-ID: <341681.c2350592345@nixpkgs.nixlore.dev>
In-Reply-To: <341681@nixpkgs.nixlore.dev>
References: <341681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341681#issuecomment-2350592345
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this means you can also remove the `mkOverride 500 false` in `installation-cd-minimal.nix`
