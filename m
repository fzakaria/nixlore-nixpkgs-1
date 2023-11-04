From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qutebrowser: reinit at 3.0.2
Date: Sat, 04 Nov 2023 17:16:41 +0000
Message-ID: <265364.c1793499754@nixpkgs.nixlore.dev>
In-Reply-To: <265364@nixpkgs.nixlore.dev>
References: <265364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265364#issuecomment-1793499754
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit repairs the vandalism.

sorry but I don't think its considered vandalism to not support a browser backend which is severely outdated and probaby rife with security vulnerabilities at this point. It was a conscious decision and one recommended by upstream.

In any case, I don't think it's a good idea to support this, but if you really want to, you should probably have some sort of warning during eval that the browser backend is the insecure.
