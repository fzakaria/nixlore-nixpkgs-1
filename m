From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gitsigns: add git as a dependency
Date: Wed, 07 Feb 2024 10:09:44 +0000
Message-ID: <285747.c1931705175@nixpkgs.nixlore.dev>
In-Reply-To: <285747@nixpkgs.nixlore.dev>
References: <285747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285747#issuecomment-1931705175
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unsure whereas the binary will be correctly propagated.
Also, adding this could lead to collisions. Hence, I drop this PR.
