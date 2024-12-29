From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnote: init at 0.15.1
Date: Sun, 29 Dec 2024 12:52:19 +0000
Message-ID: <366799.c2564715514@nixpkgs.nixlore.dev>
In-Reply-To: <366799@nixpkgs.nixlore.dev>
References: <366799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366799#issuecomment-2564715514
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage Will set HOME=$(mktemp -d) work?

I tried (in `preVersionCheck`) but it didn't work.
