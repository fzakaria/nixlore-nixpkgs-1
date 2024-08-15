From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] browsr: 1.19.0 -> 1.21.0, mupdf: 1.23.6 -> 1.24.8, python312Packages.pymupdf: 1.23.6 -> 1.24.8, python312Packages.textual-universal-directory: 1.1.0 -> 1.5.0
Date: Thu, 15 Aug 2024 09:24:40 +0000
Message-ID: <332385.c2290959140@nixpkgs.nixlore.dev>
In-Reply-To: <332385@nixpkgs.nixlore.dev>
References: <332385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332385#issuecomment-2290959140
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it is broken for a longer time and there is no urgency, we can also take the extra day or two to take the improvements.

It is my opinion that sometimes we focus too much in fixing things that doesn't really help anyone. For example, the `meta.mainProgram` change, it is fine, but it is something so trivial that can be done in a separate PR targetting `master` directly. No need to go through `staging`, and no need to be backported to this PR.

IMO, this kind ends up just discouraging newcomers that end up doing good work fixing difficult packages like this one. But I am not sure if this is the correct place to discuss this issue either, feel free to ask me in Matrix or something if you want to discuss this issue further.
