From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Mon, 02 Dec 2024 01:40:02 +0000
Message-ID: <358025.c2510389009@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2510389009
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just don't really see what we gain from switching.  We'll have to break things and/or deal with compatibility.

What we gain is using the right tool for the job, data is not meant to be stored as code.
Lockfiles are data and therefore shouldn't be code files.

That's my stance on it at least. In practice we don't actually gain anything, but keeping it like this just because of sunken cost while other nixpkgs builders were either correct from the start or have fixed this already feels like we are falling for the sunken cost fallacy.
