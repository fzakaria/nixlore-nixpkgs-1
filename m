From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix xpraWithNvenc build
Date: Sun, 22 Dec 2024 21:55:09 +0000
Message-ID: <365793.c2558615994@nixpkgs.nixlore.dev>
In-Reply-To: <365793@nixpkgs.nixlore.dev>
References: <365793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365793#issuecomment-2558615994
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect on `staging` runs until the heat death of the universe on my machine. I simply applied your suggestion and rebuilt.
> 
> @CorbinWunderlich can you verify that it works as intended on your hardware again?

Seems good on nvidia 550.90.7-grid (vgpu guest driver)
