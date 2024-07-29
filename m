From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: unstable-2022-11-07 -> unstable-2023-09-14
Date: Mon, 29 Jul 2024 16:15:40 +0000
Message-ID: <330854.c2256358265@nixpkgs.nixlore.dev>
In-Reply-To: <330854@nixpkgs.nixlore.dev>
References: <330854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330854#issuecomment-2256358265
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess that'd be more appropriate, yeah. Also, I just tested that we can run `pytest skfuzzy` in the checkPhase to point to the appropriate directory.

The current version using `preCheck` is fine, but in the other case `pytestFlagsArray = [ "skfuzzy" ]` would be preferred here.
