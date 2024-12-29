From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {luaPackages,vimPlugins}: update on 2024-12-28
Date: Sun, 29 Dec 2024 21:43:42 +0000
Message-ID: <368843.c2564845635@nixpkgs.nixlore.dev>
In-Reply-To: <368843@nixpkgs.nixlore.dev>
References: <368843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368843#issuecomment-2564845635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to split it out of nixpkgs.  But a possible thing to consider is that not everything would get built by Hydra.  (or the majority would go through staging)
