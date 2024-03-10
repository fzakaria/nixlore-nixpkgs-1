From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lost icons, cannot change fonts in foliate.
Date: Sun, 10 Mar 2024 23:16:43 +0000
Message-ID: <294533.c1987402848@nixpkgs.nixlore.dev>
In-Reply-To: <294533@nixpkgs.nixlore.dev>
References: <294533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294533#issuecomment-1987402848
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-shell -p libadwaita.devdoc --pure
> adwaita-1-demo
```

![image](https://github.com/NixOS/nixpkgs/assets/42209822/9c91e0d3-ab1a-4890-8468-16e22eb2fbf1)

An icon theme should be present to allow displaying icons in GTK apps. See related discussions here: https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450058333
