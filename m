From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: rocksdb as default storage
Date: Mon, 10 Jun 2024 13:43:59 +0000
Message-ID: <315908.c2158419391@nixpkgs.nixlore.dev>
In-Reply-To: <315908@nixpkgs.nixlore.dev>
References: <315908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315908#issuecomment-2158419391
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a specific reason that we are preventing users easily to upgrade to rocksdb with `stateVersion` older than 24.11? 
I mean preventing an accidental upgrade via `stateVersion` is absolute reasonable, but atm its not possible to use rocksdb when having a machine that is older. As we do not expect people to change their `stateVersion`, i have the feeling we are missing an option to flip to no longer use the legacy storage.
