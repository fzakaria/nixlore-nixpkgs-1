From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Sat, 25 Jan 2025 01:50:15 +0000
Message-ID: <295363.c2613715817@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2613715817
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@radex, thanks that worked for me 👍 

I added these lines:
```diff
+  # See https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-2611051415
+  virtualisation.vmVariant.virtualisation.useNixStoreImage = true;
```

So I can now run it on macOS via virtualisation.
