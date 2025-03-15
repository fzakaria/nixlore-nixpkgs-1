From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Sat, 15 Mar 2025 14:52:47 +0000
Message-ID: <390150.rc1996933932@nixpkgs.nixlore.dev>
In-Reply-To: <390150.patch.578bb68e7e55@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.patch.578bb68e7e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r1996933932
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poco/disable-broken-tests.patch b/pkgs/by-name/po/poco/disable-broken-tests.patch

Wondering if there is any benefit in using a `-U0` patch here…
