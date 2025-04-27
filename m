From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutentr: init at 0.3.3
Date: Sun, 27 Apr 2025 20:21:21 +0000
Message-ID: <394476.c2833624898@nixpkgs.nixlore.dev>
In-Reply-To: <394476@nixpkgs.nixlore.dev>
References: <394476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394476#issuecomment-2833624898
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been a lot of review cycled now, and the is package already well above the bar. The finalAttrs pattern doesn't even help much here anyway considering the hash would also need to be overridden if you want to change the version

Thanks!
