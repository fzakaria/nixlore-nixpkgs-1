From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add index option in virtual hosts
Date: Sat, 30 Dec 2023 08:27:22 +0000
Message-ID: <276863.c1872482434@nixpkgs.nixlore.dev>
In-Reply-To: <276863@nixpkgs.nixlore.dev>
References: <276863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276863#issuecomment-1872482434
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just easier to configure. And there is no need to specify it several times in different 'locations' blocks
In addition, the `root` option is present in both the `server` block and the `locations` block. Therefore, user assume that this should be the case with the `index` option. I also got confused not long ago and got an error.
