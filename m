From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: disable tests that fail on Darwin
Date: Sun, 06 Jul 2025 15:04:38 +0000
Message-ID: <422747.c3041918216@nixpkgs.nixlore.dev>
In-Reply-To: <422747@nixpkgs.nixlore.dev>
References: <422747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422747#issuecomment-3041918216
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage this one next, please. Build failures are due to `python3Packages.sentence-transformers` having a broken test (fixed in #422742)~~; this has to be merged before '742~~.
