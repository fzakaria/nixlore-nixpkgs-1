From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages with meta.license as string are always considered as free
Date: Sat, 25 Nov 2023 17:39:22 +0000
Message-ID: <269788.c1826384394@nixpkgs.nixlore.dev>
In-Reply-To: <269788@nixpkgs.nixlore.dev>
References: <269788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269788#issuecomment-1826384394
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> string licenses should be eval error, with a helpful error message

For now a warning is better.
