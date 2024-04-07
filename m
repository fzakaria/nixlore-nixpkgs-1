From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: treewide: use stdenv's {configure,c?make}Flags instead of hooks
Date: Sun, 07 Apr 2024 11:06:55 +0000
Message-ID: <302314.c2041431496@nixpkgs.nixlore.dev>
In-Reply-To: <302314@nixpkgs.nixlore.dev>
References: <302314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302314#issuecomment-2041431496
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first larger PR to nixpkgs. Is this the correct approach?

There are also likely more instances where the flags have been set wrong?
Maybe we can use some Nix-magix to query for instances where `$out` has been used without proper escaping?
