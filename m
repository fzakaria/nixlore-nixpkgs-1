From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Wed, 14 Feb 2024 07:35:40 +0000
Message-ID: <287236.c1943221516@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-1943221516
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes introduced:
- brought back polkit rules for DNS
- moved a lot of documentation from manual into options `description` and made it more comprehensive
- added `netbird-ui` wrapper: both binary and a desktop entry
- tested `netbird-ui`
- pinned wrapper to only one kind of configuration due to https://github.com/netbirdio/netbird/issues/1581
