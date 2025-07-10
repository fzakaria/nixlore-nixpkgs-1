From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Thu, 10 Jul 2025 19:51:27 +0000
Message-ID: <422076.c3058828776@nixpkgs.nixlore.dev>
In-Reply-To: <422076@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#issuecomment-3058828776
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noted that there's some debugging stuff in there (the ssh backdoor in the test) which I will happily take out. There's also a question to maybe refactor the tests a little bit further to make them more readable (the "renew-triggered" target could be extracted into the general switch function).
