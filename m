From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.11] gnutls: 3.8.3 -> 3.8.4
Date: Sun, 24 Mar 2024 21:28:54 +0000
Message-ID: <298604.c2016949688@nixpkgs.nixlore.dev>
In-Reply-To: <298604@nixpkgs.nixlore.dev>
References: <298604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298604#issuecomment-2016949688
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, there were two things going on here, so I got confused — there's a transient test failure that I thought was pkgsMusl regressing, but there's _also_ a real, persistent regression of pkgsStatic.gnutls.
