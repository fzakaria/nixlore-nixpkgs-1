From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parsedmarc: correct location of dependency management
Date: Thu, 14 Nov 2024 09:33:58 +0000
Message-ID: <337081.c2475844428@nixpkgs.nixlore.dev>
In-Reply-To: <337081@nixpkgs.nixlore.dev>
References: <337081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337081#issuecomment-2475844428
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elasticsearch-dsl is another dependency in this file. It's pulled from nixpkgs at (currently 8.15.3), but parsedmarc has a strict request for `elasticsearch-dsl==7.4.0` and thus is broken.
