From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libglycin: init at 1.2.1, glycin-loaders: refactor
Date: Thu, 12 Jun 2025 22:34:21 +0000
Message-ID: <415883.c2968339141@nixpkgs.nixlore.dev>
In-Reply-To: <415883@nixpkgs.nixlore.dev>
References: <415883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415883#issuecomment-2968339141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had my own PR for libglycin (https://github.com/NixOS/nixpkgs/pull/410593) here from a couple of weeks ago for the same alpha-stage package (bazaar). I think it might be better to split them into two separate packages completely rather than have libglycin be an override of glycin loaders. 

If a project uses libglycin, they will require the glycin-loaders if the project documentation isn't mistaken.
