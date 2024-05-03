From: "Fugoes" <Fugoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: fix darwin linking issues
Date: Fri, 03 May 2024 01:51:56 +0000
Message-ID: <308504.c2092014811@nixpkgs.nixlore.dev>
In-Reply-To: <308504@nixpkgs.nixlore.dev>
References: <308504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308504#issuecomment-2092014811
X-GitHub-Login: Fugoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter the same problem recently and I come up with another way of fixing this problem using `install_name_tool` and does not need to modify cmake files, see: https://github.com/NixOS/nixpkgs/pull/308669.
