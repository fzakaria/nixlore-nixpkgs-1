From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 21:52:45 +0000
Message-ID: <350777.c2474896905@nixpkgs.nixlore.dev>
In-Reply-To: <350777@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#issuecomment-2474896905
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my issue is having a bunch of broken packages in nixpkgs. I think keeping v1's GUI workable is viable, but I do not feel comfortable about v2. The nice thing about nixos is it is trivial to include external packaging. I think nixpkgs at the very least should contain working packages that are not trivially susceptible to breaking on upgrades and do not need pinned dependencies.
