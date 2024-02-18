From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swayosd: New version isn't backwards compatible and doesn't work out of the box
Date: Sun, 18 Feb 2024 23:45:26 +0000
Message-ID: <280041.c1951487123@nixpkgs.nixlore.dev>
In-Reply-To: <280041@nixpkgs.nixlore.dev>
References: <280041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280041#issuecomment-1951487123
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right! I can confirm that the above works :)
But why is it only possible to run the libinput-backend with elevated privileges..?
And it is quite an unconvenient workaround as I would usually not put this in my nix configuration but in the home configuration instead..
