From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] GTK applications are Broken on Wayland on Intel (but only for me?)
Date: Fri, 13 Jun 2025 04:51:37 +0000
Message-ID: <416322.c2969027610@nixpkgs.nixlore.dev>
In-Reply-To: <416322@nixpkgs.nixlore.dev>
References: <416322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416322#issuecomment-2969027610
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, there was a recent bug in the mesa driver https://gitlab.freedesktop.org/mesa/mesa/-/issues/13319 with similar artifacts. As far as I understand, the commit that caused it was reverted, if possible please try that as the Vulkan and ngl backends are a lot more efficient than the old gl one. (or wait until it makes it into nixpkgs)

> GTK 4.16.0 switching rendering backend to vulkan by default, I suppose.

The main reason I doubt this is the culprit is becuase 4.16 is slightly old at this point and any issues with vulkan specifically would have shown up already (unless you hadn't updated since last year).
