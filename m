From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.txtai: 7.4.0 -> 8.0.0; fix
Date: Fri, 01 Nov 2024 23:58:37 +0000
Message-ID: <352153.c2452734091@nixpkgs.nixlore.dev>
In-Reply-To: <352153@nixpkgs.nixlore.dev>
References: <352153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352153#issuecomment-2452734091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pgvector` update fails probably because of incompatibilities with `sqlalchemy`.
