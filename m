From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin (Plasma 6) cannot compress files using context menu
Date: Thu, 02 May 2024 21:49:06 +0000
Message-ID: <308540.c2091799244@nixpkgs.nixlore.dev>
In-Reply-To: <308540@nixpkgs.nixlore.dev>
References: <308540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308540#issuecomment-2091799244
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can not reproduce it directly on my system.
I tried to check what i enabled additionally to `services.desktopManager.plasma6.enable` and i did add `ark` to my environment.
Could you check if adding that to your `environment.systemPackages` does solve the compressing? 
If so we could/should add it to the module.


@K900 possibly you could also have an idea whats going on, as you are doing quite some plasma stuff :slightly_smiling_face:
