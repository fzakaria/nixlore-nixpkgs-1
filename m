From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 13:24:53 +0000
Message-ID: <403032.r2807043426@nixpkgs.nixlore.dev>
In-Reply-To: <403032@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#pullrequestreview-2807043426
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `nurl` part is a fix, but the rest seems a bit, uhh, bikeshed-y to me. When I apply that ninja fix and leave the original `update.sh` intact, I get the same result as you did in #403035. Does it actually fix some edge case I am unaware of or did you mean to clean the code up here?
