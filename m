From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Wed, 13 Nov 2024 22:40:04 +0000
Message-ID: <355557.c2474967245@nixpkgs.nixlore.dev>
In-Reply-To: <355557@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#issuecomment-2474967245
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry friends. I rolled back the commit marking Darwin as bad and renamed the one removing the explicit darwin import. If gtk-layer-shell ever works on Darwin, this should start working. (Unlikely, but weirder things have happened.)
