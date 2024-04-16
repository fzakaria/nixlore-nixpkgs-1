From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Tue, 16 Apr 2024 15:00:03 +0000
Message-ID: <302300.c2059306149@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2059306149
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>but its decompression speed is still way faster

The main issue with the really high compression levels isn't speed, but memory usage -- including for decompression -- as far as I understand the manpage.

That aside, I like this!
