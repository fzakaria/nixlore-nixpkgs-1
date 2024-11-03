From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/darkhttpd: change listening address default to ::1
Date: Sun, 03 Nov 2024 15:27:26 +0000
Message-ID: <353402.r2411879223@nixpkgs.nixlore.dev>
In-Reply-To: <353402@nixpkgs.nixlore.dev>
References: <353402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353402#pullrequestreview-2411879223
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense as a fix for the most common behavior (ipv6 enabled).

Machines without ipv6 do currently work correct? The PR change will break such setups with a default binding?

It seems the default should ideally be dependent on the enableipv6 option?

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
