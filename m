From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-utils: fix aa-remove-unknown read check
Date: Sun, 04 Feb 2024 20:27:05 +0000
Message-ID: <285915.r1861552666@nixpkgs.nixlore.dev>
In-Reply-To: <285915@nixpkgs.nixlore.dev>
References: <285915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285915#pullrequestreview-1861552666
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested just now. Took a while to build since it seems to have touched every package on my system :) I removed all profiles and the apparmor service restarted successfully. I then enabled two apparmor profiles and the apparmor service restarted successfully. Looks good to me.

Reviewed-by: presto8 <presto8@users.noreply.github.com>
