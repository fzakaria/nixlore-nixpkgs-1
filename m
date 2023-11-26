From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sun, 26 Nov 2023 18:33:26 +0000
Message-ID: <269551.c1826863598@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1826863598
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * (or some other identifying feature).

Alternatively, we might record the state change in `/var/lib/nixos`, which will allow for a module to be written that generalizes such behavior, for creating other files as well. That would make the solution stub-ld less ad hoc.
