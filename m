From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curlFull,curlHTTP3: unable to make HTTP3 requests, "installed libcurl version doesn't support this"
Date: Fri, 28 Jun 2024 05:49:02 +0000
Message-ID: <322711.c2196188754@nixpkgs.nixlore.dev>
In-Reply-To: <322711@nixpkgs.nixlore.dev>
References: <322711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322711#issuecomment-2196188754
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working fine for me, on d603719ec6e294f034936c0d0dc06f689d91b6c3 and nixpkgs-unstable:
```
flake on  staging [$!?⇕]
❯ nix build github:NixOS/nixpkgs/d603719ec6e294f034936c0d0dc06f689d91b6c3#curlHTTP3

flake on  staging [$!?⇕] took 27s
❯ result-bin/bin/curl --http3-only https://ny4.dev/
<!DOCTYPE html><html lang="en"><head>...
```
