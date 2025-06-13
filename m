From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] GTK applications are Broken on Wayland on Intel (but only for me?)
Date: Fri, 13 Jun 2025 14:53:06 +0000
Message-ID: <416322.c2970654853@nixpkgs.nixlore.dev>
In-Reply-To: <416322@nixpkgs.nixlore.dev>
References: <416322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416322#issuecomment-2970654853
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI the old GL backend is _gone_ in 4.18 (there's [a fork](https://github.com/kkofler/gtk) maintaining it for very old HW like the Mali-400 in the original pinephone and such). You can just say `gl` and it means `ngl` anyway now.
> 
> > given the "MESA-INTEL: warning: Haswell Vulkan support is incomplete" messages it gives frequently
> 
> Well, they kept the message but clearly Mesa is confident enough in hasvk that it's enabled by default and not gated behind an environment variable like `I_WANT_A_BROKEN_VULKAN_DRIVER`. Unfortunately regressions do happen.

Despite their confidence I can tell you that most Vulkan software that's anything more than a demo tends not to work.
