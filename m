From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgbinder: 1.1.39 -> 1.1.40
Date: Tue, 23 Jul 2024 14:40:04 +0000
Message-ID: <328798.c2245444829@nixpkgs.nixlore.dev>
In-Reply-To: <328798@nixpkgs.nixlore.dev>
References: <328798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328798#issuecomment-2245444829
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, Lomiri crashes on window resize when ran in a vm. Guess the later is not caused by this update.

(Do you have more specific instructions for reproducing this so I can debug it? The Lomiri VM test passes fine on master & this PR, and that involves resizes some windows to fullscreen.)
