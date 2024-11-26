From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Tue, 26 Nov 2024 11:05:51 +0000
Message-ID: <354535.c2500318802@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2500318802
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tracking it down, was busy investigating a production issue at work.
Can try to find out what went wrong with the hwclock invocation this ~afternoon.

I think this might be a channel-blocker, so I guess if I don't get to a solution quickly, I'd temporarily remove the `set -euo pipefail`.
