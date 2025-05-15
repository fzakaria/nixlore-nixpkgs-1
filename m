From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magika: 0.6.1 -> 0.6.2
Date: Thu, 15 May 2025 14:43:09 +0000
Message-ID: <406805.c2884084480@nixpkgs.nixlore.dev>
In-Reply-To: <406805@nixpkgs.nixlore.dev>
References: <406805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406805#issuecomment-2884084480
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm but if I run build and run it from results it works fine:

```
[I] zoid@nixos ~/c/nixpkgs (auto-update/magika)> nix-build -A magika                                                                                                                                                                          
/nix/store/lqfvq8ffg7lq8darjpa85c5wsqjxwpgb-python3.12-magika-0.6.2                                                                                                                                                                           
[I] zoid@nixos ~/c/nixpkgs (auto-update/magika)> ./result/bin/magika                                                   
WARNING: you have attempted to run `$ magika` (the Rust client), but this is not                                       
available in the python package you installed, likely because magika pipeline                                          
does not currently build binary wheels compatible with your platform settings.                                         

If you think this is a problem worth solving, please open an issue at                                                  
https://github.com/google/magika.

In the meantime, you can use the old python magika client with `$ magika-python-client`.                               
[I] zoid@nixos ~/c/nixpkgs (auto-update/magika) [1]> ./result/bin/magika-python-client README.md                       
README.md: Markdown document (text)
```
