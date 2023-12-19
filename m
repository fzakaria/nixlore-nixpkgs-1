From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Tue, 19 Dec 2023 23:02:16 +0000
Message-ID: <272569.c1863591111@nixpkgs.nixlore.dev>
In-Reply-To: <272569@nixpkgs.nixlore.dev>
References: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569#issuecomment-1863591111
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Where should this line be added?

Where you would have otherwise used just `ollama`, for example in `environment.systemPackages`. Or alternatively, as an nixos overlay (see docs).
