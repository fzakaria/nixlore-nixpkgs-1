From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki-js: ssl to database & dynamic user issue
Date: Tue, 26 Nov 2024 09:13:42 +0000
Message-ID: <359176.c2500070253@nixpkgs.nixlore.dev>
In-Reply-To: <359176@nixpkgs.nixlore.dev>
References: <359176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359176#issuecomment-2500070253
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `environmentFile` option is read by systemd, not wiki-js, so the file can (and should) only be readable by root
