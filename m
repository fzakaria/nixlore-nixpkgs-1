From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: make sddm a separate output
Date: Sat, 28 Oct 2023 22:23:01 +0000
Message-ID: <263855.c1783932741@nixpkgs.nixlore.dev>
In-Reply-To: <263855@nixpkgs.nixlore.dev>
References: <263855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263855#issuecomment-1783932741
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> What you are proposing is something in the lines of having several other outputs, like the following?
> 
> ```nix
> nordic.aurorae
> nordic.cinnamon
> nordic.color-schemes
> nordic.gnome-shell
> nordic.gtk2
> nordic.gtk3
> nordic.gtk4
> nordic.icons
> nordic.konsole
> nordic.kvantum
> nordic.metacity
> nordic.plasma
> nordic.sddm
> nordic.wallpapers
> nordic.xfwm4
> ```

Not necessarily. Just that if one is using SDDM then it would additionally fetch that special output too. Otherwise it only fetches `out`. It's more like a usability thing, people shouldn't have issues about enabling the module and having also to add that specific output to `environment.systemPackages`.
