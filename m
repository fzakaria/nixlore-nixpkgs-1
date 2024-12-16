From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 4.2.8 -> 4.2.9
Date: Mon, 16 Dec 2024 16:42:07 +0000
Message-ID: <365607.c2546120362@nixpkgs.nixlore.dev>
In-Reply-To: <365607@nixpkgs.nixlore.dev>
References: <365607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365607#issuecomment-2546120362
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why are there builds failing for your setup @philiptaron? For me it seems to work fine.

I suspect a buggy or racy Python unit test (it failed in `pycheckPhase` for `python312Packages.pyshark`, and passed on retry just now.)
