From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.11] python3Packages.python-mapnik: mark broken
Date: Tue, 26 Nov 2024 17:25:53 +0000
Message-ID: <359346.c2501535435@nixpkgs.nixlore.dev>
In-Reply-To: <359346@nixpkgs.nixlore.dev>
References: <359346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359346#issuecomment-2501535435
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking broken is not explicitly listed as acceptable for backport, but I think it's nonetheless a good idea, as the user experience is better that way (better fail early).
