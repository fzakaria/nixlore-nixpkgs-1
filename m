From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 08:56:24 +0000
Message-ID: <296127.c2003235947@nixpkgs.nixlore.dev>
In-Reply-To: <296127@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#issuecomment-2003235947
X-GitHub-Login: rsniezek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 
> ```
> 
> 
>     
> 
>   
> 
> Would be important to run it native on wayland if the env-variable (from the wiki) is set

With the variable set I get wayland decorations on the window, without the variable i get XWayland decorations (plasma6/wayland). So the flags need to be added.
