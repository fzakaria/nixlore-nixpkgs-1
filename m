From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 20 Jul 2024 11:45:12 +0000
Message-ID: <318727.r2189879467@nixpkgs.nixlore.dev>
In-Reply-To: <318727@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#pullrequestreview-2189879467
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work. My main concern is the coupling with mysql: see my inline comment. Otherwise LGTM. It might be worth mentioning in the release notes that there are no migration path other than 10->11 (OTOH it's not like nextcloud where multiple versions are packaged)?
