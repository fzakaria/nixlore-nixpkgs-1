From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: lshw fails to build when withGUI = true is set
Date: Fri, 22 Mar 2024 19:39:53 +0000
Message-ID: <298054.c2015788283@nixpkgs.nixlore.dev>
In-Reply-To: <298054@nixpkgs.nixlore.dev>
References: <298054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298054#issuecomment-2015788283
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lshw` fails to build when `withGUI = true` is set.
> 
> ```
>     (pkgs.lshw.override {
>       withGUI = true;
>     })
> ```

The above works fine for me. Which NixOS version are you running?
