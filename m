From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] voicevox: 0.23.0 -> 0.24.1; voicevox-engine: 0.23.0 -> 0.24.0; voicevox-core: 0.15.7 -> 0.15.8; python313Packages.kanalizer: init at 0.1.1
Date: Fri, 04 Jul 2025 21:36:27 +0000
Message-ID: <420296.c3037281666@nixpkgs.nixlore.dev>
In-Reply-To: <420296@nixpkgs.nixlore.dev>
References: <420296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420296#issuecomment-3037281666
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll merge this tomorrow if nobody's against it.

I might also create a followup PR that swaps out our custom bash logic for the correct installation of `voicevox_resource` into the build directories with the script that is provided by upstream.
I have not managed to get it to work yet, though.
