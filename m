From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: matugen
Date: Sun, 10 Nov 2024 22:43:44 +0000
Message-ID: <355078.c2466970901@nixpkgs.nixlore.dev>
In-Reply-To: <355078@nixpkgs.nixlore.dev>
References: <355078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355078#issuecomment-2466970901
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nartsisss looks like upstream re-released V2.4.0 which changed the hash after you updated the package. Updating the source hash fixes it for me, builds fine
