From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: 0.4.4 -> 0.5.2
Date: Thu, 04 Jan 2024 22:24:11 +0000
Message-ID: <278448.c1877841363@nixpkgs.nixlore.dev>
In-Reply-To: <278448@nixpkgs.nixlore.dev>
References: <278448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278448#issuecomment-1877841363
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat! 

Generally we strive to disable coverage testing when possible, seeing as it is a development hygiene check and not a correctness check in an of itself.

There is duplicate work in #275063, which is struggling with the same darwin check errors as this PR does. The push-and-wait-for-ofborg debugging loop has been slow, with low attention over the holidays.
