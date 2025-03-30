From: "641i130" <641i130@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: failed to install network library
Date: Sun, 30 Mar 2025 13:13:56 +0000
Message-ID: <391622.c2764558657@nixpkgs.nixlore.dev>
In-Reply-To: <391622@nixpkgs.nixlore.dev>
References: <391622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391622#issuecomment-2764558657
X-GitHub-Login: 641i130
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not able to launch either:
```
$ bambu-studio     
[2025-03-30 08:12:15.715790] [0x00007fc482858940] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
Gtk-Message: 08:12:15.767: Failed to load module "colorreload-gtk-module"
loading network module at /home/caret/.config/BambuStudio/plugins/libbambu_networking.so
after dlopen, network_module is 0xea4fd20
free(): invalid pointer
[1]    250206 IOT instruction (core dumped)  bambu-studio
```
Something weird happened after upgrading my system. Not sure if something broke in the package recently.
