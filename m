From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Hardware enablement policies in nixpkgs
Date: Thu, 04 Apr 2024 16:16:20 +0000
Message-ID: <301541.c2037643101@nixpkgs.nixlore.dev>
In-Reply-To: <301541@nixpkgs.nixlore.dev>
References: <301541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301541#issuecomment-2037643101
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely agree with the sentiment of moving some things from nixos-hardware to nixpkgs, maybe a first good candidate would be the Framework module? It seems pretty well written, also how would the structure of this work? Could ``nixos-generate-config`` automatically determine which computer the user has and install that specific profile for their machine?
