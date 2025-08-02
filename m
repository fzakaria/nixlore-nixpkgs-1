From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu25: init at 25.0.0-beta.34
Date: Sat, 02 Aug 2025 20:52:53 +0000
Message-ID: <421377.c3146718870@nixpkgs.nixlore.dev>
In-Reply-To: <421377@nixpkgs.nixlore.dev>
References: <421377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421377#issuecomment-3146718870
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased, updated to EA 33, and simplified the handling of the "EA" special case in `common.nix` by appending `-beta.33` to the `jdkVersion` property in `25.nix`.

JavaFX and the aarch64-darwin download are still not available from Zulu, so this PR will remain a _DRAFT_.
