From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not open Mathematica's documentation file
Date: Mon, 20 May 2024 00:04:17 +0000
Message-ID: <312742.c2119462231@nixpkgs.nixlore.dev>
In-Reply-To: <312742@nixpkgs.nixlore.dev>
References: <312742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312742#issuecomment-2119462231
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on your experiment, the cause of this issue must exist somewhere in the interaction between `kde-open` using `kioclient 6.0.4` and `Mathematica`, though I am unsure whether it is due to incompatibility.

@NixOS/qt-kde Do you have any insights into this behavior?
