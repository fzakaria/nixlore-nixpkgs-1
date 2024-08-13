From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: fix cross build
Date: Tue, 13 Aug 2024 14:58:29 +0000
Message-ID: <334339.c2286468111@nixpkgs.nixlore.dev>
In-Reply-To: <334339@nixpkgs.nixlore.dev>
References: <334339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334339#issuecomment-2286468111
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please, enable `strictDeps`. (Aids in avoiding to break cross compiling.) (Add it before `nativeBuildInputs` attribute.)

Done.
