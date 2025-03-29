From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gpsd (socket path)
Date: Sat, 29 Mar 2025 09:44:03 +0000
Message-ID: <393480.c2763258866@nixpkgs.nixlore.dev>
In-Reply-To: <393480@nixpkgs.nixlore.dev>
References: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480#issuecomment-2763258866
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @raboof, so I've taken time to understand the problem thanks to your explanation. 
Looking at the gpsd package now and I see there's already a patch for SConscript, so I'll add this fix to that patch so there won't be need to alter the build sandbox.
