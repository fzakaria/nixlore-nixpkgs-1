From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcpkg: Linux arm64 requires VCPKG_FORCE_SYSTEM_BINARIES
Date: Mon, 19 Aug 2024 20:28:42 +0000
Message-ID: <335868.c2297393175@nixpkgs.nixlore.dev>
In-Reply-To: <335868@nixpkgs.nixlore.dev>
References: <335868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335868#issuecomment-2297393175
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, this is something that happens normally as well (but I might be wrong, I can't remember having tested it). I think it's something to keep in mind for #330859, but I'm not sure about setting it in the wrapper. If we do set it, we should at least provide some sort of option to opt back to default behaviour.

However, I don't really see how you would use vcpkg if you don't set it? Maybe we should look through some of the vcpkg history, to see if there's a good reason they don't make it the default when cross compiling?
