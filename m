From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: make getFirstOutput support strings
Date: Mon, 26 May 2025 08:33:06 +0000
Message-ID: <410779.c2908960410@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779#issuecomment-2908960410
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not work if `strictDeps` is spelled correctly.

:facepalm: 
Wish I could finish those `mkDerivation` refactors yesterday, but we're ways away from having a checked variant of it.

`nativeBuildInputs` works, but that would get the wrong splice.
I suppose `dev` should use input propagation to add itself as a native build input? @Ericson2314
