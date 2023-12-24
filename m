From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dico: missing python and guile modules
Date: Sun, 24 Dec 2023 15:13:13 +0000
Message-ID: <276391.c1868539127@nixpkgs.nixlore.dev>
In-Reply-To: <276391@nixpkgs.nixlore.dev>
References: <276391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276391#issuecomment-1868539127
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the dependencies just need to be added to `nativeBuildInput` as well so autoconf can discover them, I'll look into making a PR.
