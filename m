From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Packet Tracer 8 install broken
Date: Sat, 09 Nov 2024 14:53:11 +0000
Message-ID: <291445.c2466246804@nixpkgs.nixlore.dev>
In-Reply-To: <291445@nixpkgs.nixlore.dev>
References: <291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291445#issuecomment-2466246804
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cooparo 
I had a similar issue.  Finally realized the file wasn't named exactly as it is in the output.  Make sure the file name is exact before adding it to nix store.  I had an underscore in the wrong place, took me an hour to realize.
