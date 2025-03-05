From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Wed, 05 Mar 2025 17:02:49 +0000
Message-ID: <370003.c2701547246@nixpkgs.nixlore.dev>
In-Reply-To: <370003@nixpkgs.nixlore.dev>
References: <370003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370003#issuecomment-2701547246
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly checked OSQuery source code, it does not look like they support it.


Backport in #387336
