From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdrop: 0.5.0 -> 0.6.0
Date: Mon, 02 Sep 2024 17:33:41 +0000
Message-ID: <338832.c2325136541@nixpkgs.nixlore.dev>
In-Reply-To: <338832@nixpkgs.nixlore.dev>
References: <338832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338832#issuecomment-2325136541
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know why ofborg does checks for darwin and adds the `rebuild-darwin` label, although the package defines `platforms = platforms.linux;`?
