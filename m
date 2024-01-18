From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: fix darwin build
Date: Thu, 18 Jan 2024 14:49:46 +0000
Message-ID: <280559.c1898624934@nixpkgs.nixlore.dev>
In-Reply-To: <280559@nixpkgs.nixlore.dev>
References: <280559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280559#issuecomment-1898624934
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chose staging because this PR applies fixes to qtwebengine. After a quick grepping of Nixpkgs, I guessed that would trigger a relatively high number of rebuilds.
