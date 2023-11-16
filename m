From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Thu, 16 Nov 2023 20:58:55 +0000
Message-ID: <267936.c1815302651@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#issuecomment-1815302651
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also like to remove the `mysql.initialScript` from the test, and use the unix socket authentication by default, but: https://bugs.schedmd.com/show_bug.cgi?id=18219

What's the motivation for replacing the initial script with socket auth?
