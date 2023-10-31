From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Tue, 31 Oct 2023 22:47:23 +0000
Message-ID: <264661.c1788138422@nixpkgs.nixlore.dev>
In-Reply-To: <264661@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1788138422
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @schoettl, welcome to nixpkgs!

This change is looking fine, but unfortunately I think there's gonna be some problems with the part that is adding you to the maintainer list. Traditionally, nixpkgs has avoided adding people to the maintainer list until they are marked as maintainer of a module or a package. This is to avoid having a bunch of maintainers with nothing to maintain, cluttering the list for no reason. I suggest you either mark yourself as a maintainer of this module, or wait with adding yourself to this list until you either create a new package, module, or just want to mark yourself as maintainer of something else.
