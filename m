From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Mon, 23 Sep 2024 18:58:29 +0000
Message-ID: <344025.c2369119129@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-2369119129
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's part of `kdepim-addons`, which is, confusingly, a separate package, and pulls in most of Plasma, which is why it's not enabled by default.
