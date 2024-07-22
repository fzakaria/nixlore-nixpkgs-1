From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Mon, 22 Jul 2024 09:29:09 +0000
Message-ID: <324693.c2242506025@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2242506025
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is that easier if i can't test that on a real system?

1. Branch-off Nixpkgs master.
2. Copy the commits from this PR.
3. Copy the commits from the module PR.
4. Optionally, avoid copying the libvmi commit from this PR, and copy the commits from #328873
5. Profit.
