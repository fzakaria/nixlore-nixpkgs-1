From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: Steam's desktop session doesn't invoke systemd unit graphical-session.target
Date: Mon, 23 Jun 2025 17:01:02 +0000
Message-ID: <419121.c2997216850@nixpkgs.nixlore.dev>
In-Reply-To: <419121@nixpkgs.nixlore.dev>
References: <419121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419121#issuecomment-2997216850
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> direct people to Jovian instead.

I took a gander at Jovian-NixOS, but seems rather exorbitant for the task at hand. I'd prefer to stick with stock NixOS.

> given its somewhat questionable legal status, and the overall SteamOS-brained-ness

Could you expand on that topic? I'm unfamiliar with the ecosystem around this aspect of packaging around steam.

@K900 , As a guess after looking at the Jovian org, are you referring to their vendor-ing SteamOS assets and configs?

- https://github.com/Jovian-Experiments/Jovian-NixOS/blob/52b86b86d925ec00c836ecc6d36f9c947bb15736/pkgs/gamescope-session/default.nix#L118-L123 
- https://github.com/Jovian-Experiments/PKGBUILDs-mirror/blob/jupiter-main/gamescope/start-gamescope-session
- https://github.com/Jovian-Experiments/PKGBUILDs-mirror/blob/jupiter-main/gamescope/gamescope-session.target
- https://github.com/Jovian-Experiments/PKGBUILDs-mirror/blob/1a4d8312f7d7691a0b5d89d2ce78d547b8efe421/README.md?plain=1#L59-L61

I suppose this is extracted from distributions of SteamOS, but not published as FOSS source from Valve's GitHub org?

---

> but maybe we should drop the current Steam session hack

Would the patch above still be insufficient? I'd be willing to resort to a personal override for patching `steam-gamescope`, but unsure how that would be succinctly expressed.
