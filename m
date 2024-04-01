From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve the default Firefox installation in Gnome ISO to ease nixos new users.
Date: Mon, 01 Apr 2024 18:43:25 +0000
Message-ID: <300577.c2030339102@nixpkgs.nixlore.dev>
In-Reply-To: <300577@nixpkgs.nixlore.dev>
References: <300577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300577#issuecomment-2030339102
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, if you know how to make these two extension work in firefox :
- https://addons.mozilla.org/fr/firefox/addon/gnome-shell-integration
- https://addons.mozilla.org/fr/firefox/addon/gsconnect

with firefox installed this way
```
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.username = {
    isNormalUser = true;
    description = "Username";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      firefox
    #  thunderbird
    ];
  };
```
then it's great and it could replace my suggestion. It certainly should be written somewhere in some documentation (the official one for example) but I really could not find it.
