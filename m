From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Fri, 27 Jun 2025 10:09:44 +0000
Message-ID: <417221.c3012463977@nixpkgs.nixlore.dev>
In-Reply-To: <417221@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#issuecomment-3012463977
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Error in SQL transaction: ...bff4sy71r3byp1k7xk2i-lua-5.2.4-env/share/lua/5.2/DBI.lua:54: Cannot load driver MySQL. Available drivers are: SQLite3

Can we just disable the MySQL test? If someone else wants to take over the test, they can… MySQL isn‘t the default.
