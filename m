From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Wed, 03 Apr 2024 13:32:00 +0000
Message-ID: <287236.c2034623930@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2034623930
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > probably caused by NixOS tests being run offline?
> 
> Tested on [d8fe5e6](https://github.com/NixOS/nixpkgs/commit/d8fe5e6c92d0d190646fb9f1056741a229980089):

Then it must be caused by my patch making daemon think it was already configured.
