From: "CrazyWolf13" <CrazyWolf13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: Unable to start on amd64
Date: Mon, 20 Jan 2025 18:25:45 +0000
Message-ID: <374645.c2603037295@nixpkgs.nixlore.dev>
In-Reply-To: <374645@nixpkgs.nixlore.dev>
References: <374645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374645#issuecomment-2603037295
X-GitHub-Login: CrazyWolf13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've contacted their support, they told me while they don't directly support nixos and any non-official package, they have the following steps I can try:

```
cd ~/.cache/Proton && rm -rf VPN
cd ~/.config/Proton && rm -rf VPN
```

And those actually solved my issues, they GUI is back!!
