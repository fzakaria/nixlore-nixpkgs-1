From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authentik,authentik.outposts.{ldap,radius,proxy}: 2025.4.1 -> 2024.6.4
Date: Thu, 17 Jul 2025 11:31:24 +0000
Message-ID: <424713.c3083708675@nixpkgs.nixlore.dev>
In-Reply-To: <424713@nixpkgs.nixlore.dev>
References: <424713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424713#issuecomment-3083708675
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looks like that worked. aarch64 still failed on ofborg, but in the psycopg tests, maybe some flakiness? I've rebased on the current master and will run CI again.
