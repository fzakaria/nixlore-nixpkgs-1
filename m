From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tigervnc: 1.14.0 -> 1.15.0, also use `tag` / `hash` / `finalAttrs`
Date: Thu, 22 May 2025 11:24:27 +0000
Message-ID: <409035.c2900865251@nixpkgs.nixlore.dev>
In-Reply-To: <409035@nixpkgs.nixlore.dev>
References: <409035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409035#issuecomment-2900865251
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master the darwin builds fail as well, so perhaps set meta.platforms to linux for now if we can't get it to work on darwin
