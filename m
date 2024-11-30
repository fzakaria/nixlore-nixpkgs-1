From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] runInLinuxVM: refactor structuredAttrs support, fix disko
Date: Sat, 30 Nov 2024 13:15:43 +0000
Message-ID: <360413.r2470903457@nixpkgs.nixlore.dev>
In-Reply-To: <360413@nixpkgs.nixlore.dev>
References: <360413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360413#pullrequestreview-2470903457
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This indeed makes the reproducer from #359782 build (as well as `hello` with/without structured attrs and the systemd-boot tests also look good).

As mentioned before, I think this is the better approach.
@mindavi does this also fix the issues you had? If so, I'd go ahead and merge.

Sorry for the inconvenience!

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
