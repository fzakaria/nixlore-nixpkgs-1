From: "derpolipp" <derpolipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-wifi-hotspot: fails to run hostapd
Date: Sun, 26 Jan 2025 02:09:46 +0000
Message-ID: <376608.c2614174749@nixpkgs.nixlore.dev>
In-Reply-To: <376608@nixpkgs.nixlore.dev>
References: <376608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376608#issuecomment-2614174749
X-GitHub-Login: derpolipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me.
> 
> ![Image](https://github.com/user-attachments/assets/9b044319-017b-4ba0-8126-24a374e49639)
> 
> ```
> ❯  wihotspot 
> Couldn't open config file for reading.
> pkexec --user root create_ap wlp13s0 enp14s0 'John' 'testhellobro' --mkconfig /etc/create_ap.conf 
> Config options written to '/etc/create_ap.conf'
> ```
> 
> Indeed the file `/etc/create_ap.conf` didn't exist before but it was created after I setup a connection.

I hope this does not cross over into "request for support" territory: if it does I will close the issue. But I emphasize that all I did was run `nix flake update` and got this error, and when I revert to my old lock file and run `nixos-rebuild switch` the program works as normal. I attach them here and changed the extension since apparently Github does not allow `.lock` files attached. How should I proceed?

[flake-new.lock.txt](https://github.com/user-attachments/files/18548628/flake-new.lock.txt)
[flake.lock.txt](https://github.com/user-attachments/files/18548627/flake.lock.txt)
