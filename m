From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Sun, 10 Dec 2023 10:24:19 +0000
Message-ID: <272645.c1848921688@nixpkgs.nixlore.dev>
In-Reply-To: <272645@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#issuecomment-1848921688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unable to leave comment on the changes, so I am writing it here.
> 
> Line 20 of the script should be aarch64 update I believe.
> 
> Also could you let me know what is the use case of `nix-update` over just replacing with `sed` so that I can leverage the same in future scripts, and how does it work with the bot auto-updating ?

It's also doing hash prefetching in this case. In general it can also do a few other things: https://github.com/Mic92/nix-update/
