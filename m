From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/anubis: Add common Open Graph and webmaster email settings
Date: Tue, 15 Apr 2025 03:39:51 +0000
Message-ID: <398483.c2803691207@nixpkgs.nixlore.dev>
In-Reply-To: <398483@nixpkgs.nixlore.dev>
References: <398483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398483#issuecomment-2803691207
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's worth noting that settings which apply to all instances can already be set via `defaultSettings` by users.

Actually, they can't. To be honest, I'm not entirely sure how your module all works, but I do know that unless the options are explicitly declared in `commonSubmodule`, they do not show up in the systemd unit when defined via `defaultOptions`, hence this PR. They do show up if you define it per instance, however. 

So on second thought, it seems like that behavior wasn't intended and it should probably be fixed instead of just adding more options?

> For multi-line descriptions, make sure there's a blank line between paragraphs. Markdown treats 2 consequetive lines without a blank line the same paragraph, which results in a very long line when rendered.

oh whoops. I always forget markdown is like that.
