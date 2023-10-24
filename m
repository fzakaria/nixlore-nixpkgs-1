From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/garage: set `StateDirectory` if used at all
Date: Tue, 24 Oct 2023 22:12:03 +0000
Message-ID: <263234.c1778125664@nixpkgs.nixlore.dev>
In-Reply-To: <263234@nixpkgs.nixlore.dev>
References: <263234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263234#issuecomment-1778125664
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I wonder if we should also make the NixOS module add `{meta,}data_dir` to `ReadWritePaths` if they don't point to `/var/lib/garage`...
