From: "nik-rev" <nik-rev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferrishot: init at 0.1.0
Date: Wed, 16 Apr 2025 15:51:50 +0000
Message-ID: <399006.c2810013896@nixpkgs.nixlore.dev>
In-Reply-To: <399006@nixpkgs.nixlore.dev>
References: <399006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399006#issuecomment-2810013896
X-GitHub-Login: nik-rev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nik-rev have you already built `ferrishot` on darwin through nix? Are you familiar with the error I mentioned above?

Yes, I was able to build it in the github CI: https://github.com/nik-rev/ferrishot/actions/runs/14433549229/job/40471245304

I tested it both on Windows and Linux and it works so I assume it works on MacOS too, although I haven't tested it since I don't have a mac.

I have not built it with Nix on Darwin though.
