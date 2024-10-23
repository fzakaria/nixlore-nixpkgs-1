From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dita-ot: allow install plugins
Date: Wed, 23 Oct 2024 11:18:26 +0000
Message-ID: <350678.c2431776514@nixpkgs.nixlore.dev>
In-Reply-To: <350678@nixpkgs.nixlore.dev>
References: <350678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350678#issuecomment-2431776514
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi fellow Nix-user,
thank you very much for your inquiry. That is indeed something that I did not think about when I created the package. Sadly, I'll not have time to work on this until the mid of November. 

If you want to do it yourself, please go ahead :) 

Just some thoughts from my side on the two solution suggested here:
> I like the declarative approach more as it is more the "Nix"-way to do things. You have everything you need right in the Nix-store and do not need any executable outside of it on your system. The imperative approach might be the one being more understandable, but you'll have stuff outside the nix store (aka mutable objects) that destroy reproducibility (i.e., you run the same Nixified project twice and might get different results).
