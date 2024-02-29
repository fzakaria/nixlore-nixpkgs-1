From: "U2C9727A4" <U2C9727A4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: tcmalloc issue in older native source games
Date: Thu, 29 Feb 2024 06:30:21 +0000
Message-ID: <292139.c1970493151@nixpkgs.nixlore.dev>
In-Reply-To: <292139@nixpkgs.nixlore.dev>
References: <292139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292139#issuecomment-1970493151
X-GitHub-Login: U2C9727A4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you post a log of what happens when you try to launch TF2? Specifically, here’s how you can get a log of TF2’s stdout and stderr:
> 
>     1. Open your Steam library.
> 
>     2. Right click on Team Fortress 2 and select “Properties…”
> 
>     3. Set the launch options to `%command% &> log.txt`
> 
>     4. Close out of the properties window.
> 
>     5. Launch TF2.
> 
> 
> That will create a file named “log.txt” in TF2’s root folder. If you could post that log file, that would be super helpful.

Heres the file 
# Its from the generation that cannot launch TF2
[TF2.log](https://github.com/NixOS/nixpkgs/files/14443766/TF2.log)
