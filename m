From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yubikey not recognised by gpg
Date: Fri, 18 Oct 2024 06:18:55 +0000
Message-ID: <349249.c2421520050@nixpkgs.nixlore.dev>
In-Reply-To: <349249@nixpkgs.nixlore.dev>
References: <349249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349249#issuecomment-2421520050
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @foolnotion Oddly enough, I had to completely delete the `scdaemon.conf` file off my system (managed via home-manager), and I had the following options set for it
> 
> ```
>   programs.gpg.scdaemonSettings = {
>     reader-port = "Yubico Yubi";
>     disable-ccid = true;
>   };
> ```

I also manage it via home-manager and `scdaemon.conf` is now just an empty file. But I think this solution breaks other things - for instance linux login.
