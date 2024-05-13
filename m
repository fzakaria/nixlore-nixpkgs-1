From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update mpv propagatedBuildInputs
Date: Mon, 13 May 2024 05:29:39 +0000
Message-ID: <311268.c2106685398@nixpkgs.nixlore.dev>
In-Reply-To: <311268@nixpkgs.nixlore.dev>
References: <311268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311268#issuecomment-2106685398
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstreaming changes as advised a while back in Matrix from my Nix config. These changes are currently employed in my system overlay. Some packages will require certain build inputs for mpv when it is used as a dependency. These are just a few of the common libraries that I've observed to be searched for.
