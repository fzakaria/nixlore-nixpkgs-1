From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] high-tide: 0.1.5 -> 0.1.6
Date: Tue, 10 Jun 2025 08:19:55 +0000
Message-ID: <415471.c2958132128@nixpkgs.nixlore.dev>
In-Reply-To: <415471@nixpkgs.nixlore.dev>
References: <415471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415471#issuecomment-2958132128
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a change in high-tide that added discord rich presence. The required python library for this is currently not available in nixpkgs, but I did open a PR for it:

https://github.com/NixOS/nixpkgs/pull/415147
