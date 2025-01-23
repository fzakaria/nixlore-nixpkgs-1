From: "humaidq-tii" <humaidq-tii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: daq broke on unstable
Date: Thu, 23 Jan 2025 07:57:05 +0000
Message-ID: <372356.c2609091747@nixpkgs.nixlore.dev>
In-Reply-To: <372356@nixpkgs.nixlore.dev>
References: <372356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372356#issuecomment-2609091747
X-GitHub-Login: humaidq-tii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems like the source url is a dead link:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/da/daq/package.nix#L19

Looking at the error log, seems like a simple issue introduced by gcc14.
