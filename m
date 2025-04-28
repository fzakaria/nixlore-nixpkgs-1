From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vtk: 9.2.6 -> 9.4.2
Date: Mon, 28 Apr 2025 16:35:17 +0000
Message-ID: <385080.c2835838294@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080#issuecomment-2835838294
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bcdarwin !

Thanks for the update.

I think the `otb` package is failing possibly because it still replies on a modified version of ITK i.e 5.3.0. However I would assume VTK version 9.4.2 isn't compatible with it.

Can we add `vtk_9_2` to the override as well ? [here](https://github.com/bcdarwin/nixpkgs/blob/70fb9fbe0324d82d729fe06583c9747a149c2156/pkgs/by-name/ot/otb/package.nix#L79)
