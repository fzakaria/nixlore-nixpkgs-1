From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6 lrelease not found
Date: Tue, 23 Jan 2024 12:04:23 +0000
Message-ID: <283188.c1905896631@nixpkgs.nixlore.dev>
In-Reply-To: <283188@nixpkgs.nixlore.dev>
References: <283188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283188#issuecomment-1905896631
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @romildo is this issue about building 23.12 ? Not against it, just a bit unusual since it hasn't been merged yet

It is about updating mpc-qt to version 23.12, which migrated to qt6. The mentioned PR fails to build due to the issue reported here. Therefore this issue has to be fixed before mpc-qt can be updated in the nixpkgs repository.
