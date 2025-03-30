From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.lze: 0.10.0 -> 0.11.0
Date: Sun, 30 Mar 2025 03:18:32 +0000
Message-ID: <393088.c2764361488@nixpkgs.nixlore.dev>
In-Reply-To: <393088@nixpkgs.nixlore.dev>
References: <393088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393088#issuecomment-2764361488
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the nixpkgs plugin updater run for this now?
> 
> Does the new updater work?
> 
> Do I have to do this anymore?
> 
> Edit: Nope this needs to be updated with luarocks-packages-updater, which may or may not work idk yet.
> 
> Edit 2: luarocks-packages-updater deletes most of the plugins. Im going to go ahead and not do that.

Yeah, the updater was having issues with crashing out and not updating stuff so a stop gap fix was to let it skip failures updating, but it doesn't properly retain old plugin information so it doesn't include it in the generated update. Haven't had any time to fix it up so just revert those deletions during batch updates..
