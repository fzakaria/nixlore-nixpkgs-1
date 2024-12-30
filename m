From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: systemd missing explicit openssl dependency
Date: Mon, 30 Dec 2024 20:24:12 +0000
Message-ID: <369446.c2565885537@nixpkgs.nixlore.dev>
In-Reply-To: <369446@nixpkgs.nixlore.dev>
References: <369446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369446#issuecomment-2565885537
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libfido2 propagates openssl, so it should work if you re-enable Fido support. 
Tho (IMHO) openssl should be pulled in by itself and not via a transitive dependency 

https://github.com/NixOS/nixpkgs/pull/311675 did fix some combination issues, but also kinda introduced this issue as previously the combination wasn't even possible 

Do you know which of all the options are using openssl?
