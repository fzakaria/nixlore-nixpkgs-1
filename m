From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aomenc buffer overflow
Date: Fri, 16 Aug 2024 21:43:14 +0000
Message-ID: <335229.c2294352407@nixpkgs.nixlore.dev>
In-Reply-To: <335229@nixpkgs.nixlore.dev>
References: <335229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335229#issuecomment-2294352407
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd imagine this is an issue with our build of libaom itself (or an upstream bug) rather than av1an, especially since you mention other encoders work fine and the log here is also blaming the encoder
