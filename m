From: "barsoosayque" <barsoosayque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luarocks-packages-updater runs into rate limits
Date: Tue, 12 Nov 2024 12:09:26 +0000
Message-ID: <347478.c2470365921@nixpkgs.nixlore.dev>
In-Reply-To: <347478@nixpkgs.nixlore.dev>
References: <347478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347478#issuecomment-2470365921
X-GitHub-Login: barsoosayque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered the same error while trying to update `teal-language-server`. I tried both
```
nix run nixpkgs#luarocks-packages-updater -- -p 10 -t "$TOKEN"
```
and 
```
nix-shell -p luarocks-packages-updater --run "luarocks-packages-updater -p 10 -t $TOKEN"
```
but nothing seems to work ? I get 403s from github.
