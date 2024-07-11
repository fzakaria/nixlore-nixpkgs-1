From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcgiwrap: fix doc for socket owner defaults
Date: Thu, 11 Jul 2024 13:46:36 +0000
Message-ID: <326298.c2222986414@nixpkgs.nixlore.dev>
In-Reply-To: <326298@nixpkgs.nixlore.dev>
References: <326298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326298#issuecomment-2222986414
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~I don't think this is a great default.~.
> 
> Nvm, this is just kinda a maximally restrcited socket ownership.

Yes it's completely locked by default.
But I think we can go further and require a value to be explicitly configured: https://github.com/NixOS/nixpkgs/pull/326315
