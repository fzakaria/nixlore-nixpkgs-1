From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GNOME updates 2024-01-09
Date: Sat, 13 Jan 2024 14:46:17 +0000
Message-ID: <279843.c1890477573@nixpkgs.nixlore.dev>
In-Reply-To: <279843@nixpkgs.nixlore.dev>
References: <279843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279843#issuecomment-1890477573
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might want to disable doCheck for folks again

Fine for me (though we are already on `--timeout-multiplier 4` I might consider this abnormal).

Is that a specific subtest that stuck? It would be really weird if it randomly stuck at 31/32 as said in https://github.com/NixOS/nixpkgs/commit/3d6f2ec9e800d52c3b82d440c147bf2963803548
