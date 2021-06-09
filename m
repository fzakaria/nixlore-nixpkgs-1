From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate documentation for language specific libraries in nixpkgs manual
Date: Wed, 09 Jun 2021 15:39:43 +0000
Message-ID: <126375.c857811074@nixpkgs.nixlore.dev>
In-Reply-To: <126375@nixpkgs.nixlore.dev>
References: <126375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126375#issuecomment-857811074
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR coq `extra-lib` is general purpose and I mean it to be fully integrated into the general `lib`.
See https://github.com/NixOS/nixpkgs/pull/113661 where the `extra-lib` file disappears completely, so I prefer working towards integration rather than a specific means to generate the documentation.

CC @Zimmi48 @vbgl
