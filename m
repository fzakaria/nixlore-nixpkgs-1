From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-dispatcher: fix pygobject3
Date: Fri, 10 May 2024 11:00:16 +0000
Message-ID: <310291.c2104407288@nixpkgs.nixlore.dev>
In-Reply-To: <310291@nixpkgs.nixlore.dev>
References: <310291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310291#issuecomment-2104407288
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapPythonPrograms` also read `makeWrapperArgs` and finally calls `wrapProgram`.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/interpreters/python/wrap.sh
