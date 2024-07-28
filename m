From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 28 Jul 2024 12:36:20 +0000
Message-ID: <310474.c2254504336@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2254504336
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @gador Could we provide a writable /opt/todesk?
> 
> You can bind-mount the host `var/lib/todesk` to `opt` (just as you've already done on with `bubblewrap`)  with `extraBwrapArgs` https://github.com/NixOS/nixpkgs/blob/cbc5ae3b206044435f68984663afc2686e4bc5f4/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L17 
> 
> Generally I would suggest you read through that file and adapt  `buildFHSenv` to your `bubblewrap` command. This makes it cleaner in the overall package and makes maintenance in the future easier.  

@gador Is it ok to create /opt? I do not think we should do these thing to pollute the user environment because no programs do that.
