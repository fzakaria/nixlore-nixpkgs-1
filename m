From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Mon, 22 Jul 2024 23:30:08 +0000
Message-ID: <328937.c2243979709@nixpkgs.nixlore.dev>
In-Reply-To: <328937@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#issuecomment-2243979709
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 considering that you have to put a specific baseline hash for the built-in baseline to work, I don't think it would improve the situation all that much as you'll probably have to patch the baseline hash instead, or revert back to a git baseline instead.

Unless I haven't understood the use case correctly?
