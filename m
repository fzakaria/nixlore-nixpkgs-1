From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update astral-sh uv to 0.2.18
Date: Mon, 01 Jul 2024 16:11:27 +0000
Message-ID: <323832.c2200553476@nixpkgs.nixlore.dev>
In-Reply-To: <323832@nixpkgs.nixlore.dev>
References: <323832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323832#issuecomment-2200553476
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the update but we first have to merge https://github.com/NixOS/nixpkgs/pull/322953 (updating ruff to 0.5).
However, this is breaking many downstram changes because of CLI changes. We'll probably have to wait a bit.
