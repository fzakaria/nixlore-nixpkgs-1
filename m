From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] warzone2100: 4.4.0 -> 4.4.1
Date: Mon, 11 Dec 2023 15:56:32 +0000
Message-ID: <272701.c1850364885@nixpkgs.nixlore.dev>
In-Reply-To: <272701@nixpkgs.nixlore.dev>
References: <272701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272701#issuecomment-1850364885
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the url we fetch from is incorrect and always redirects to the latest version. I'm merging this since 4.4.0 is also broken anyway, and I'll fix the url in another pr.
