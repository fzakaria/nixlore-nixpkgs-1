From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Mon, 14 Jul 2025 11:57:37 +0000
Message-ID: <401737.c3069213681@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-3069213681
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two of these machines are quite similar in terms of `systemPackages` (my desktop and laptop PCs, GNOME etc), the third one is a server with a much more minimal package set but with ECC RAM. All machines are running NixOS. The failure is observed only on the desktop one. Its march is alderlake, if it has any significance.

Comparing closure hashes didn't help unfortunately—they are the same. AFAIK the sandboxing is enabled by default on Linux systems, but what are its caveats? Can it leak the external environment in a non-deterministic way because Hydra is able to build the package from time to time?

EDIT: it's very weird that spamd appears to detect the sample spammy letter correctly according to its logs but fails to set the required headers.
