From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: mark cross as broken, fix cmake invocation
Date: Mon, 21 Apr 2025 05:43:55 +0000
Message-ID: <399738.c2817683782@nixpkgs.nixlore.dev>
In-Reply-To: <399738@nixpkgs.nixlore.dev>
References: <399738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399738#issuecomment-2817683782
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does CPU feature detection using the builder CPU. And $cmakeFlags are required to successfully cross-compile at all, I think.
(At present it does not cross compile to e.g. aarch64: [log](https://paste.fliegendewurst.eu/GXLf2c.log).)
