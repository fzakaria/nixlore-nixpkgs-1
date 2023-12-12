From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: fix build
Date: Tue, 12 Dec 2023 04:17:06 +0000
Message-ID: <273677.c1851273179@nixpkgs.nixlore.dev>
In-Reply-To: <273677@nixpkgs.nixlore.dev>
References: <273677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273677#issuecomment-1851273179
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have linux so I cannot test this but removing host-specific if-guards is always nice. I'm surprised the version of automake is hard-coded like that--is that normal? I don't know anything about automake. Or autoconf. I don't even know what the difference is between the two. 🤷‍♀️🙂
