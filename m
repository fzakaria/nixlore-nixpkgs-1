From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Thu, 15 Feb 2024 18:22:18 +0000
Message-ID: <287497.c1946858006@nixpkgs.nixlore.dev>
In-Reply-To: <287497@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#issuecomment-1946858006
X-GitHub-Login: dev-nis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qt6.qtbase is currently broken on Darwin, so can't test this: [#288842 (comment)](https://github.com/NixOS/nixpkgs/pull/288842#issuecomment-1946423014)

Actually, the program seems to build fine without `qtbase`, so I pushed a new commit removing the dependency. Let's see if it builds on Darwin now
