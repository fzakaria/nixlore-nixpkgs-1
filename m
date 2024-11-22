From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Fri, 22 Nov 2024 19:19:28 +0000
Message-ID: <354535.r2455458154@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#pullrequestreview-2455458154
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't say anything about the temporary directory -> build directory part - I don't know enough about this code to understand the implications of that beyond the fact that it seems to fix things here ;)

Everything else LGTM. I didn't build again, just read through it.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
