From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: block mistakenly allowed syscalls
Date: Thu, 13 Feb 2025 23:02:24 +0000
Message-ID: <381630.c2657888127@nixpkgs.nixlore.dev>
In-Reply-To: <381630@nixpkgs.nixlore.dev>
References: <381630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381630#issuecomment-2657888127
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can't we keep everything in a single line? Saving us the trouble of translating back and forth.
> 
> I'm fine with either, a common pattern used for that is something like `("~" + lib.concatStringsSep " " systemCallsList)`

I mean we can do `... = [ "~@clock @debug @module @mount @reboot @swap @cpu-emulation @obsolete @timer @chown @setuid @privileged @keyring @ipc" ]`
