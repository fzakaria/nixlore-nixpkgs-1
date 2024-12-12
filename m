From: "omarcresp" <omarcresp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 12 Dec 2024 17:32:02 +0000
Message-ID: <327982.c2539582544@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2539582544
X-GitHub-Login: omarcresp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fork from @MarceColl also for my usage of zen browser meanwhile the pkgs is approve. the thing with this flakes is that it didnt build from source it just packages the image zen browser provides which didnt align with nixpkgs idea where pkgs should be built from source whenever it is possible

Also, I recommend using flakes like https://github.com/0xc000022070/zen-browser-flake for zen browser because of the auto update (we have github actions that update the flake versions without the need of manual work). Zen browser is highly unstable yet and depending on nixpkgs update cycle to get the newer versions or rollbacks may be counter productive, specially if you're in a stable channel. I rather having my zen outside the radar of nixpkgs through flakes so that i can update and revert it individually without messing my pkgs channel at least until zen become stable
