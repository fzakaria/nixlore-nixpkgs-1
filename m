From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: change `${pname}` to string literal
Date: Fri, 18 Jul 2025 11:13:09 +0000
Message-ID: <336172.c3089120341@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172#issuecomment-3089120341
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation you have given previously for this sort of change, https://github.com/NixOS/nixpkgs/pull/387725#issuecomment-2924073216 (which also doesn't make sense in all possible cases), doesn't apply for `rec` set `pname` etc. at all. Why do this?
