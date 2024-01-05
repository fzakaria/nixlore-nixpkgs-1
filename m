From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `findutils` does not provide the command `locate`
Date: Fri, 05 Jan 2024 22:39:39 +0000
Message-ID: <279004.c1879343116@nixpkgs.nixlore.dev>
In-Reply-To: <279004@nixpkgs.nixlore.dev>
References: <279004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279004#issuecomment-1879343116
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the long.description:

>       The tools supplied with this package are:
> 
>           * find - search for files in a directory hierarchy;
>           * xargs - build and execute command lines from standard input.
> 
>       The following are available in the locate output:
> 
>           * locate - list files in databases that match a pattern;
>           * updatedb - update a file name database;
   
So to use locate you have to do:
       
    nix-shell -p findutils.locate
