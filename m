From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil: fix soname of libgerbil on darwin
Date: Wed, 13 Dec 2023 01:20:07 +0000
Message-ID: <273803.c1853115082@nixpkgs.nixlore.dev>
In-Reply-To: <273803@nixpkgs.nixlore.dev>
References: <273803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273803#issuecomment-1853115082
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glow-lang` failing to build is a known issue: some recent bug fix changed some order of evaluations and caused unit tests to fail that depended on the previous one for the exact numbering of gensyms.
