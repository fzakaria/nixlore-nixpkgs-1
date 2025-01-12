From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade from 28 to 29 fails because of the Files app
Date: Sun, 12 Jan 2025 11:16:37 +0000
Message-ID: <322621.c2585691537@nixpkgs.nixlore.dev>
In-Reply-To: <322621@nixpkgs.nixlore.dev>
References: <322621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322621#issuecomment-2585691537
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, with the logs you showed me I can't really say what went wrong.
> 
> 
> 
> Is your Nextcloud installed at the default location or anywhere else?
> 
> Can you show me which permissions the files & folders in your data directory have?
> 
> Also, sharing your NixOS config for Nextcloud might help.
> 
> 

I disabled apps and then it worked. Not sure how state is managed related to apps, but we seem to be missing something in the upgrade of these.
