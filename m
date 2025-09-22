From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Mon, 22 Sep 2025 00:49:48 +0000
Message-ID: <293498.c3316418255@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-3316418255
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @afh and me had a bit of a conversation thinking about wether an alternative approach would be to provide `darwin.fetchPKG` and `darwin.fetchDMG` functions to provide almost the same drop in package complexity, but without having to explain darwin.installBinaryPackage to everyone. Still just a thought experiment, but never the less an interesting idea. Feedback welcome.

that would be really good, however, how do we  deal with maintaining notarization though? as fixup can break many packages
