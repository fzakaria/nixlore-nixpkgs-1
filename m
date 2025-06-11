From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: do not build examples and tests if not configured to
Date: Wed, 11 Jun 2025 12:28:26 +0000
Message-ID: <415768.r2916931834@nixpkgs.nixlore.dev>
In-Reply-To: <415768@nixpkgs.nixlore.dev>
References: <415768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415768#pullrequestreview-2916931834
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If we don't run the checks in the derivation itself (which I'm not opposed to -- it takes a while to compile everything) we have to run them somewhere in the `passthru.tests`. We rely heavily on the upstream testing being run as part of build in nixpkgs.
