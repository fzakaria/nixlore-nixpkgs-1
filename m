From: "mailbun" <mailbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pantum-driver
Date: Tue, 18 Jun 2024 11:46:56 +0000
Message-ID: <319347.c2175906134@nixpkgs.nixlore.dev>
In-Reply-To: <319347@nixpkgs.nixlore.dev>
References: <319347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319347#issuecomment-2175906134
X-GitHub-Login: mailbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a proper solution, but I uploaded driver as release in a mockup github repository (https://github.com/jilinoleg/pantum-driver-fake-url) and made a copy of .nix file locally, changing the link in fetcher (but not the checksum). 

It seems to build with this hack, though I am yet to fully rebuild my system to check if driver actually works after that.
