From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: treewide: use stdenv's {configure,c?make}Flags instead of hooks
Date: Sun, 07 Apr 2024 17:45:29 +0000
Message-ID: <302314.c2041542503@nixpkgs.nixlore.dev>
In-Reply-To: <302314@nixpkgs.nixlore.dev>
References: <302314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302314#issuecomment-2041542503
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks :)

> I also found $(out)

Isnt this only valid in `makeFlags` as make expands them internally?

I am wondering which case would be considered best practice here?
