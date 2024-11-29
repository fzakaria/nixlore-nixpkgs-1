From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpipe: 12.0 -> 13.2
Date: Fri, 29 Nov 2024 23:44:17 +0000
Message-ID: <358493.c2508736548@nixpkgs.nixlore.dev>
In-Reply-To: <358493@nixpkgs.nixlore.dev>
References: <358493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358493#issuecomment-2508736548
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find a single reference to the added inputs, meaning they do nothing. If these are needed at runtime then consider wrapping xpipe or introducing a `programs.xpipe.enable` option
