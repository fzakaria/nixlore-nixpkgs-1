From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: disable JS test suite on Darwin
Date: Mon, 15 Jul 2024 18:05:16 +0000
Message-ID: <325844.c2229089635@nixpkgs.nixlore.dev>
In-Reply-To: <325844@nixpkgs.nixlore.dev>
References: <325844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325844#issuecomment-2229089635
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @emilazy, wasn’t this already fixed in #262124? The merge into staging was really weird.

https://github.com/NixOS/nixpkgs/blob/924367a5f731db266bd39fe97fe6c0d9291dfd51/pkgs/development/web/nodejs/nodejs.nix#L149-L158
