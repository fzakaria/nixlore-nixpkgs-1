From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Mon, 23 Jun 2025 18:52:38 +0000
Message-ID: <419116.c2997615007@nixpkgs.nixlore.dev>
In-Reply-To: <419116@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#issuecomment-2997615007
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small but important update: I’ve packaged the `tlib` as its own derivation so we can take advantage of Nix’s build caching and significantly reduce build time.
