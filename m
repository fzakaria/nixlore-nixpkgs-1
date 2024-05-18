From: "PerfMonk" <PerfMonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.hyprland.envVars.enable` breaks SDDM and X11 sessions
Date: Sat, 18 May 2024 15:56:05 +0000
Message-ID: <308287.c2118865163@nixpkgs.nixlore.dev>
In-Reply-To: <308287@nixpkgs.nixlore.dev>
References: <308287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308287#issuecomment-2118865163
X-GitHub-Login: PerfMonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here using Hyprland with Budgie as a second desktop.  
Thanks for solution :+1:  `programs.hyprland.envVars.enable = false;` works!
