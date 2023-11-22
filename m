From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pycairo: backport test fix
Date: Wed, 22 Nov 2023 12:32:17 +0000
Message-ID: <269158.c1822687210@nixpkgs.nixlore.dev>
In-Reply-To: <269158@nixpkgs.nixlore.dev>
References: <269158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269158#issuecomment-1822687210
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryango Sorry, I should have mentioned that you needed to "import" `fetchpatch` as well.
