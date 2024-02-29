From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.11] stdenv: substituteStream: deprecate --replace in favor of --replace-{fail,warn,quiet}
Date: Thu, 29 Feb 2024 09:53:27 +0000
Message-ID: <292069.c1970781395@nixpkgs.nixlore.dev>
In-Reply-To: <292069@nixpkgs.nixlore.dev>
References: <292069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292069#issuecomment-1970781395
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building https://github.com/NixOS/nixpkgs/pull/292041 on top of this change
