From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_5: pin stdenv to GCC 12
Date: Mon, 04 Dec 2023 21:44:44 +0000
Message-ID: <271954.c1839533111@nixpkgs.nixlore.dev>
In-Reply-To: <271954@nixpkgs.nixlore.dev>
References: <271954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271954#issuecomment-1839533111
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you switch the base branch to `staging`?  Since the `gcc13` upgrade is going to `staging` there isn't really any need for this on `master`.

Once my build finishes I'll merge this and rebase https://github.com/NixOS/nixpkgs/pull/268097
