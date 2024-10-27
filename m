From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 27 Oct 2024 16:36:52 +0000
Message-ID: <308097.c2440091049@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2440091049
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Does anyone happen to have any older generations in which you could try ALVR and see if it works?

If someone updated their system more often than me between sep28 and oct20, they might have an easier time figuring out what exact package update broke alvr/steamvr. 
For me ALVR (and steamvr settings!) works on my oct1 generation (when the latest update had been on sep28), and breaks on the next generation (a flake update on oct20).

If someone updated more often than me, their nix store diff-clojures between the latest working and oldest broken generations will probably be way smaller than mine, so way easier to pin point the change that was the culprit for this. 

As you can see [here](https://github.com/alvr-org/ALVR/issues/2476#issuecomment-2440059892), my diff is really long so it’ll take a while for me to test it. I’ll try testing it later today tho, if no one figures this out by then.
