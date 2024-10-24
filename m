From: "universish" <universish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 01:18:04 +0000
Message-ID: <350383.c2434005762@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2434005762
X-GitHub-Login: universish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to try the instructions on the website:
https://wiki.nixos.org/w/index.php?title=Appimage#Run
I checked to see if it was installed:
```
nix-env -q | grep appimage-run
appimage-run
```
 first I deleted the appimage-run program that I installed with the  `nix-env -iA nixos.appimage-run` command with this command:
`nix-env -e appimage-run` 
I checked to see if it was installed:
`nix-env -q | grep appimage-run`
removed.
```
nix-shell -p appimage-run
bash: export:  'RANLİB=ranlib': geçerli bir tanımlayıcı değil
```
translated:
`bash: export:  'RANLİB=ranlib': is not a valid identifier`

could not be established
