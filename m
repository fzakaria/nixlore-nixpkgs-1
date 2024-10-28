From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Mon, 28 Oct 2024 04:52:44 +0000
Message-ID: <347222.c2440549339@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440549339
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On another topic: why not repackage the binary provided by the github-project of zen browser instead of building the whole thing from scratch?
> 
> Building from source aligns with Nix's reproducibility idea: if it can be built in some environment, then it should work fine in that environment. For Zen, finding an efficient way to build it might take a while. In the meantime, you can use a flatpack version
> 
> ```
> flatpak install flathub io.github.zen_browser.zen
> ```
> 
> I tried and it's working fine (the generic version is expected to be slower than building it from the source) just need to [enable flatpak on NixOS](https://nixos.org/manual/nixos/stable/index.html#module-services-flatpak)

flatpak does work but presents a few other flatpak-related issues that running natively doesn't present.
