From: "hensou" <hensou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Tue, 02 Jul 2024 09:09:02 +0000
Message-ID: <322970.c2202423712@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2202423712
X-GitHub-Login: hensou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue https://github.com/NixOS/nixpkgs/issues/107233 might be related.
Unsetting XDG_SESSION_TYPE prevent this dialog from showing up, however it only shares a black screen.
