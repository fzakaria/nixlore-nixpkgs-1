From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql/citus: fix syscall filter and add test
Date: Fri, 07 Feb 2025 04:55:47 +0000
Message-ID: <379769.c2641946664@nixpkgs.nixlore.dev>
In-Reply-To: <379769@nixpkgs.nixlore.dev>
References: <379769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379769#issuecomment-2641946664
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure looks related to `rustc`, so I assume this is due to the state of `staging`.
