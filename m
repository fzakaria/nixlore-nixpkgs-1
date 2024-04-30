From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: fix self inclusive src
Date: Tue, 30 Apr 2024 10:52:45 +0000
Message-ID: <307564.c2084983965@nixpkgs.nixlore.dev>
In-Reply-To: <307564@nixpkgs.nixlore.dev>
References: <307564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307564#issuecomment-2084983965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to download zlib which is totally unrelated to the package itself and I remember similar issues in the past.
