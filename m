From: "uxodb" <uxodb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland: Default Invalid Session Entry
Date: Sun, 17 Nov 2024 04:41:15 +0000
Message-ID: <355912.c2480923686@nixpkgs.nixlore.dev>
In-Reply-To: <355912@nixpkgs.nixlore.dev>
References: <355912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355912#issuecomment-2480923686
X-GitHub-Login: uxodb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue, had to fix the default entry by enabling
 ```
services.displayManager.sddm.settings = { 
  General = {
    DefaultSession = "hyprland.desktop";
  };
};
