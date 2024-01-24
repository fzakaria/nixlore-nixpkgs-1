From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunar missing dependency
Date: Wed, 24 Jan 2024 15:58:59 +0000
Message-ID: <283516.c1908425286@nixpkgs.nixlore.dev>
In-Reply-To: <283516@nixpkgs.nixlore.dev>
References: <283516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283516#issuecomment-1908425286
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known issue which nothing can be done about outside of NixOS module system because xfconf needs dbus. There's already an option and an entry in the NixOS wiki thunar page
