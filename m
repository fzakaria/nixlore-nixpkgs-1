From: "ilovethensa" <ilovethensa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Thu, 18 Apr 2024 12:24:43 +0000
Message-ID: <304997.c2063744376@nixpkgs.nixlore.dev>
In-Reply-To: <304997@nixpkgs.nixlore.dev>
References: <304997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304997#issuecomment-2063744376
X-GitHub-Login: ilovethensa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Uncompress DaVinci_Resolve_18.6.6_Linux.run of type 02 @ offset 193760
> 
> Write on output file failed because No space left on device
> ```

Where does nix build packages? i run tmpfs that might the issue
