From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Sat, 21 Jun 2025 17:24:47 +0000
Message-ID: <417247.r2947820840@nixpkgs.nixlore.dev>
In-Reply-To: <417247@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#pullrequestreview-2947820840
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's add the alias check, there probably won't be any more advanced usage than this!

Overall the diff looks good to me. Other than the few nits, I think it'd be better to inform users that they can skip the check with the risk of plugins not being properly installed.
