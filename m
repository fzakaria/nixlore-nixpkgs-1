From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm-oracle: 23.0.2 -> 24
Date: Sun, 13 Jul 2025 23:10:20 +0000
Message-ID: <423088.r3014383920@nixpkgs.nixlore.dev>
In-Reply-To: <423088@nixpkgs.nixlore.dev>
References: <423088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423088#pullrequestreview-3014383920
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does the following:

1. Replaces GraalVM 23.0.2 with 24
2. Replaces GraalVM 17.0.12 with 21.0.6
3. Adds `throw` with "EOL" message if 17 or 23 is requested.

Personally, I would like to see separate PRs for adding new versions and removing EOL versions, but given that GraalVM and other JDKs on Nixpkgs are struggling to stay up-to-date and that most don't share my opinion on this subject I think this PR can be merged as is.

It would be nice if someone would explain the difference between the approach to `libonnxruntime.so` taken here and in PR #423224.
