From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where_is_my_sddm theme not being used despite being set.
Date: Wed, 12 Jun 2024 03:10:08 +0000
Message-ID: <319181.c2162020035@nixpkgs.nixlore.dev>
In-Reply-To: <319181@nixpkgs.nixlore.dev>
References: <319181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319181#issuecomment-2162020035
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I just bricked my system on accident haha. I have enabled the "No more than 2 generations" configuration in Nix so now that I modified my configuration.nix and rebooted the only two configurations available are the ones that have the broken sddm_theme that doesn't let me login!

Still, I can confirm my password is typed correctly! So I don't know what the issue could be.

Do you know of a way to enter a shell to login from within this theme? When I press F1 all I can see are this options:

![IMG_20240611_210848.jpg](https://github.com/NixOS/nixpkgs/assets/45268815/0726a35e-cd31-439d-b065-69aa2ed4b0e6)

None of which will open a Terminal to try to login (⁠T⁠T⁠)
