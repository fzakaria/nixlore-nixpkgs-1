From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] percona: update packages, init 8.4
Date: Fri, 04 Oct 2024 15:35:31 +0000
Message-ID: <346027.c2393974862@nixpkgs.nixlore.dev>
In-Reply-To: <346027@nixpkgs.nixlore.dev>
References: <346027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346027#issuecomment-2393974862
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our internal extended test suite currently fails for `percona-server_8_4`, but this is likely cause by native password authentication now being disabled by default.
I added this change to the NixOS 24.11 release notes.

For `percona-server_8_0` the test suite still passes.
