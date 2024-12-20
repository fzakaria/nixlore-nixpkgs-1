From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zed-editor: 0.165.4 -> 0.166.1
Date: Fri, 20 Dec 2024 15:24:15 +0000
Message-ID: <356757.c2557214603@nixpkgs.nixlore.dev>
In-Reply-To: <356757@nixpkgs.nixlore.dev>
References: <356757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356757#issuecomment-2557214603
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall I think this is ready. There are some more improvements that could be done to the updateScript of livekit-webrtc (currently it works directly on the branch name while it should fetch the latest commit rev of the m114 branch instead and pass that to gclient2nix), and I'm also not entirely sure about the `version = "m114";` (should it be `version = "114-unstable-2024-06-05";` instead? WebRTC does not have tagged versions).
> 
> I also again want to emphasize the amount of work @WeetHet contributed, without who this would not have been possible. :)

Well done guys !
