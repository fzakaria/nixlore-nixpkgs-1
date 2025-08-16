From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document: The behavior of `NIXOS_OZONE_WL` is a bit unnatural and undocumented
Date: Sat, 16 Aug 2025 10:16:03 +0000
Message-ID: <291051.c3193562773@nixpkgs.nixlore.dev>
In-Reply-To: <291051@nixpkgs.nixlore.dev>
References: <291051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291051#issuecomment-3193562773
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a similar documentation here: https://wiki.nixos.org/wiki/Wayland#Electron_and_Chromium

And also, anothea mention of `ELECTRON_OZONE_PLATFORM_HINT` and another apparently Arch specific there:

From [Reddit: r/linux - "Chromium 141 will now use Wayland" (comments 1moyx7f / comment n8fzytg)](https://www.reddit.com/r/linux/comments/1moyx7f/comment/n8fzytg/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button):

> ### Global electron
>
> `/etc/environment`
> ```
> # Allow Electron 28 and up apps to run on Wayland
> ELECTRON_OZONE_PLATFORM_HINT=auto
> ```
> 
> ### Chromium Arch Linux specific
>
> `~/.config/chromium-flags.conf`
> ```conf
> --ozone-platform-hint=auto
> --gtk-version=4
> ```

---

Admittedly, I am quite confused about why `NIXOS_OZONE_WL` is an `environment.sessionVariables` rather than a defined NixOS / Home Manager option
