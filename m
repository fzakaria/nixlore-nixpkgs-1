From: "ozwaldorf" <ozwaldorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: 0.12.1 -> 1.0.0
Date: Thu, 03 Jul 2025 19:12:04 +0000
Message-ID: <420112.c3033348756@nixpkgs.nixlore.dev>
In-Reply-To: <420112@nixpkgs.nixlore.dev>
References: <420112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420112#issuecomment-3033348756
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see "Tested, as applicable: " is checked, but the package doesn't have any passthru tests. So this doesn't apply or what did you do here?

The package tests are ran during the check phase, as well as testing the binary itself
