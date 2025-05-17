From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zeronsd: fix acl permissions
Date: Sat, 17 May 2025 11:46:34 +0000
Message-ID: <391231.r2848258121@nixpkgs.nixlore.dev>
In-Reply-To: <391231@nixpkgs.nixlore.dev>
References: <391231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391231#pullrequestreview-2848258121
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I had to read up on the mask parameter for ACLs, but according to the [docs](https://man7.org/linux/man-pages/man5/acl.5.html#ACL_TEXT_FORMS:~:text=tag%20type%20ACL_GROUP%29.-,mask,-A%20mask%20ACL) this should fix the issue. LGTM.
I have to say though that I don't actively use Zerotier anymore since I switched to Tailscale.

Reviewed-by: dstengele <dstengele@users.noreply.github.com>
