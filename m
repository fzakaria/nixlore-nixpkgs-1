From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: add multi-master-check and zonefiles-write options
Date: Wed, 27 Mar 2024 18:54:27 +0000
Message-ID: <290510.c2023717071@nixpkgs.nixlore.dev>
In-Reply-To: <290510@nixpkgs.nixlore.dev>
References: <290510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290510#issuecomment-2023717071
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized one of the options I added copied the older ones in using the obsolete `lib.mdDoc`, so I also removed the rest of its usages too. Hope that's not too far out of scope.
