From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Fri, 05 Jul 2024 12:25:21 +0000
Message-ID: <318599.c2210786659@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2210786659
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a way forward: I do see value in making fcgiwrap multi-instance, so I wouldn't like to have to outright revert all of this.

How about we introduce the multi-instance options as maybe `services.fcgiwraps.<name>` and deprecate `services.fcgiwrap`, forwarding it to `services.fcgiwraps.default`?
