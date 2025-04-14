From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/anubis: Add common Open Graph and webmaster email settings
Date: Mon, 14 Apr 2025 16:59:12 +0000
Message-ID: <398483.c2802330713@nixpkgs.nixlore.dev>
In-Reply-To: <398483@nixpkgs.nixlore.dev>
References: <398483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398483#issuecomment-2802330713
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff mostly LGTM, but I believe it's worth noting that settings which apply to all instances can already be set via `defaultSettings` by users.

Additionally, per RFC42 part 2, I think it would be best to only declare options that are interesting and useful enough to the user (like `OG_PASSTHROUGH` and `WEBMASTER_EMAIL`, but not `OG_EXPIRY_TIME`).
I will admit that my initial inclusion of basically all available configuration options was a mistake and goes against the RFC, so take my advice with a grain of salt.

For multi-line descriptions, make sure there's a blank line between paragraphs. Markdown treats 2 consequetive lines without a blank line the same paragraph, which results in a very long line when rendered.
