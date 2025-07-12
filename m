From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.xnatpy: 0.5.1 -> 0.7.2
Date: Sat, 12 Jul 2025 15:51:38 +0000
Message-ID: <364393.c3065723554@nixpkgs.nixlore.dev>
In-Reply-To: <364393@nixpkgs.nixlore.dev>
References: <364393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364393#issuecomment-3065723554
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated and dependency relaxed. The code does not seem to use removed Pydicom v2 functionality but it can't be guaranteed it's not broken since the tests are disabled, but this is due to the Pydicom bump in Nixpkgs regardless of the present PR - maybe that's what I meant before?
