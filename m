From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjay: fix build by applying custom fix
Date: Sun, 25 May 2025 13:47:17 +0000
Message-ID: <410746.c2907837441@nixpkgs.nixlore.dev>
In-Reply-To: <410746@nixpkgs.nixlore.dev>
References: <410746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410746#issuecomment-2907837441
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, nothing to say on the diff, good work!

However, it seems that this package has not been very active upstream (10 years without clear maintenance) and is still using GTK2 which is deprecated since 2020.

Maybe we should consider dropping it altogether?

- #410814
