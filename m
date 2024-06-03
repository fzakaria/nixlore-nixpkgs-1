From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix installing gdb scripts
Date: Mon, 03 Jun 2024 18:34:57 +0000
Message-ID: <310856.c2145869313@nixpkgs.nixlore.dev>
In-Reply-To: <310856@nixpkgs.nixlore.dev>
References: <310856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310856#issuecomment-2145869313
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whitelist in the sense of https://sourceware.org/gdb/current/onlinedocs/gdb.html/Auto_002dloading-safe-path.html ? the documentation says it does not load from XDG_DATA_DIRS
