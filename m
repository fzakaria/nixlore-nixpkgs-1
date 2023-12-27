From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jam: set std=c89
Date: Wed, 27 Dec 2023 18:00:46 +0000
Message-ID: <277024.c1870516903@nixpkgs.nixlore.dev>
In-Reply-To: <277024@nixpkgs.nixlore.dev>
References: <277024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277024#issuecomment-1870516903
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @abl,

Thanks for the contribution! Can you expand a little on what this change is doing? Is it just to silence some of the compilation warnings?

I'm not opposed to landing this but I'm also not sure this code was written with _any_ C standard in mind. ;)
