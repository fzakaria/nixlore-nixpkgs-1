From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sat, 07 Dec 2024 02:40:09 +0000
Message-ID: <350069.c2524820019@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2524820019
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I finally figured it out. I had to actually install the package via `environment.systemPackages` and that the error go away in the gui. 🤔 Still odd though but anyway, everything looks good to me to merge 👍🏾  Probably should put a note down in the wiki about having to make sure the monado vulkan layers is actually installed and not just in the extraPackages.
