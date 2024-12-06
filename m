From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Packages.pack: init at 2024-02-07
Date: Fri, 06 Dec 2024 00:01:18 +0000
Message-ID: <344109.c2521760177@nixpkgs.nixlore.dev>
In-Reply-To: <344109@nixpkgs.nixlore.dev>
References: <344109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344109#issuecomment-2521760177
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kaelte `pack update` is a self-update command. I haven’t thought on how we might support it because you cannot of course write to the location where nix installs pack so self updating feels out of scope for a nix installation of pack. I think if you want to use pack’s self update then there is no reason to install pack via nix since you aren’t managing the install via nix once you self update — pack can be installed on a nix machine using pack’s install instructions if you’d like it installed to pack’s default location in your home folder where it supports self updating.
