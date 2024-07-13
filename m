From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Sat, 13 Jul 2024 20:51:31 +0000
Message-ID: <326083.c2227100643@nixpkgs.nixlore.dev>
In-Reply-To: <326083@nixpkgs.nixlore.dev>
References: <326083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326083#issuecomment-2227100643
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @anjakefala and @pacien! =).

Quick question for a Nix newbie - if I'm currently using nixpkgs-unstable (default on the [templates](https://github.com/dustinlyons/nixos-config) I'm using) - but Visidata hasn't cut a new release yet with this fix just yet - and nixpkgs is using 3.0.2 ([visidata default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/visidata/default.nix)) - is there an easy way to have it build from the visidata develop branch instead?

Or is it just a case of waiting for the next visidata release, and then also for the nixpkgs to get updated?
