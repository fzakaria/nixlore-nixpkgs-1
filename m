From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-wifi-hotspot: fails to run hostapd
Date: Sun, 26 Jan 2025 10:38:17 +0000
Message-ID: <376608.c2614318767@nixpkgs.nixlore.dev>
In-Reply-To: <376608@nixpkgs.nixlore.dev>
References: <376608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376608#issuecomment-2614318767
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try with something like

```
env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY /nix/store/r63giif8mfbjfc9xfpqz5ij7rdssn5gl-linux-wifi-hotspot-4.7.2/bin/wihotspot
```

Also, make sure to have polkit enabled.
