From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraStructuredConfig seems to be ignored when using linuxManualConfig
Date: Fri, 31 Oct 2025 07:20:17 +0000
Message-ID: <307014.c3471607296@nixpkgs.nixlore.dev>
In-Reply-To: <307014@nixpkgs.nixlore.dev>
References: <307014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307014#issuecomment-3471607296
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, though the title is outdated. This issue wasn't a typo between `extraStructuredConfig` and `structuredExtraConfig`, but rather applied to all three of `extraStructuredConfig`, `structuredExtraConfig`, and even just `extraConfig`.
