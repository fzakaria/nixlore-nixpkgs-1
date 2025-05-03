From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Sat, 03 May 2025 20:49:52 +0000
Message-ID: <398370.c2848803495@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-2848803495
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > lslocks | grep switch-to-configuration.lock
> 
> ```
> elen in eihort /run/nixos 
> > ls
>  switch-to-configuration.lock
> elen in eihort /run/nixos 
> > lslocks | grep switch-to-configuration.lock
> elen in eihort /run/nixos 
> > (status 1, output nothing)
> ```

Got it, that's unfortunate, I was hoping that would give us the answer as to what was locking this file. I'll try and reproduce on my end.
