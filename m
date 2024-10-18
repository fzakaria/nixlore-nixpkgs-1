From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yubikey not recognised by gpg
Date: Fri, 18 Oct 2024 03:16:41 +0000
Message-ID: <349249.c2421210425@nixpkgs.nixlore.dev>
In-Reply-To: <349249@nixpkgs.nixlore.dev>
References: <349249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349249#issuecomment-2421210425
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@foolnotion Oddly enough, I had to completely delete the `scdaemon.conf` file off my system (managed via home-manager), and I had the following options set for it
```
  programs.gpg.scdaemonSettings = {
    reader-port = "Yubico Yubi";
    disable-ccid = true;
  };
```
