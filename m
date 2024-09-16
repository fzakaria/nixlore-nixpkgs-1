From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefly-iii & firefly-iii-data-importer NixOS Module fail to start
Date: Mon, 16 Sep 2024 14:53:35 +0000
Message-ID: <342285.c2353156147@nixpkgs.nixlore.dev>
In-Reply-To: <342285@nixpkgs.nixlore.dev>
References: <342285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342285#issuecomment-2353156147
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that would make sense.
But do you happen to know how I can create an overlay to fix the issue?
Overwriting `phpPackages.composer` or `php83Packages.composer` doesn't seem to have the desired effect.
