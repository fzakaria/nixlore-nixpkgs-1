From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Thu, 28 Dec 2023 01:03:50 +0000
Message-ID: <275214.c1870725438@nixpkgs.nixlore.dev>
In-Reply-To: <275214@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#issuecomment-1870725438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Go 1.4 is written in C. It can build Go 1.17.3 which can build 1.21.5. The path is short and Go builds very fast.

That's interesting. I thought we would need to build every second version. If it it really just those 3 builds then that would probably be viable to bootstrap.
