From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6 lrelease not found
Date: Tue, 23 Jan 2024 13:53:55 +0000
Message-ID: <283188.c1906108000@nixpkgs.nixlore.dev>
In-Reply-To: <283188@nixpkgs.nixlore.dev>
References: <283188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283188#issuecomment-1906108000
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've been having this issue for long: https://github.com/NixOS/nixpkgs/issues/214765. The current fix is just to patch individual packages and hope qmake fade out one day.
