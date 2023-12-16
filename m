From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.system-monitor-next: Patch to fix runtime errors
Date: Sat, 16 Dec 2023 19:13:21 +0000
Message-ID: <274140.c1858910233@nixpkgs.nixlore.dev>
In-Reply-To: <274140@nixpkgs.nixlore.dev>
References: <274140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274140#issuecomment-1858910233
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good, but it would be nice if you could also do the following things additionally:

- Last commit on `system-monitor` is over a year old, I think we can safely remove the manual packaging for now
- Add a rename/alias from `system-monitor` to `system-monitor-next`, as it is a pretty straightforward continuation despite the different slug. Actually, we might even consider renaming `system-monitor-next` into `system-monitor` completely because of this.
- Since you maintained `system-monitor` previously, it would be cool to add yourself as maintainer of `system-monitor-next` through the override
