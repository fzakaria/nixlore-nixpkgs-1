From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia `withPackages` fails with packages outside of registry
Date: Thu, 06 Jun 2024 03:33:51 +0000
Message-ID: <279853.c2151348738@nixpkgs.nixlore.dev>
In-Reply-To: <279853@nixpkgs.nixlore.dev>
References: <279853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279853#issuecomment-2151348738
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A relative path would be treated the same by Nix (if you use `--impure` as needed), so that shouldn't require any extra work.
