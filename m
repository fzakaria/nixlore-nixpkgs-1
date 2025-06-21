From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ciscoPacketTracer8
Date: Sat, 21 Jun 2025 09:10:19 +0000
Message-ID: <418660.c2993476653@nixpkgs.nixlore.dev>
In-Reply-To: <418660@nixpkgs.nixlore.dev>
References: <418660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418660#issuecomment-2993476653
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, unfortunately it's not an easy fix like https://github.com/NixOS/nixpkgs/pull/418546, as the .deb file doesn't contain libxml. We need to build the older libxml, preferably do https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2993452568
