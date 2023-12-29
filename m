From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable ipv6 on darwin
Date: Fri, 29 Dec 2023 05:41:30 +0000
Message-ID: <277078.c1871744511@nixpkgs.nixlore.dev>
In-Reply-To: <277078@nixpkgs.nixlore.dev>
References: <277078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277078#issuecomment-1871744511
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is a compile error in [configure.ac](https://github.com/curl/curl/blob/69b6953681d3e3172e27ef59c541d6b705ad6f9b/configure.ac#L1659C1-L1659C1) due to the function not declaring a return type.

submitted upstream PR: https://github.com/curl/curl/pull/12607
