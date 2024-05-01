From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.hyprland.envVars.enable` breaks SDDM and X11 sessions
Date: Wed, 01 May 2024 20:53:58 +0000
Message-ID: <308287.c2089124795@nixpkgs.nixlore.dev>
In-Reply-To: <308287@nixpkgs.nixlore.dev>
References: <308287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308287#issuecomment-2089124795
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable wayland support for SDDM? (`services.displayManager.sddm.wayland.enable`)
