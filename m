From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.10-mistune
Date: Sat, 15 Feb 2025 23:13:09 +0000
Message-ID: <381110.c2661141961@nixpkgs.nixlore.dev>
In-Reply-To: <381110@nixpkgs.nixlore.dev>
References: <381110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381110#issuecomment-2661141961
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florpe is it from nwg-displays or another package? I had only fixed it for nwg-displays by updating the dependencies and hoped that no other package would use that package on that three year old python version, otherwise it might just be needed to add the runtime dependency for older versions to mistune, although I'd rather update the affected package instead, if possible
