From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: Component not found: font
Date: Sat, 07 Dec 2024 00:43:06 +0000
Message-ID: <362193.c2524710059@nixpkgs.nixlore.dev>
In-Reply-To: <362193@nixpkgs.nixlore.dev>
References: <362193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362193#issuecomment-2524710059
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is because gflanguages needs old protobuf ([src](https://github.com/googlefonts/gftools/blob/f7057fa03dcdad8782f520edf9fdb8507deb464a/pyproject.toml#L40-L41)), and that is now removed from nixpkgs.
