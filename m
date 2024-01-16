From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilternet: init at 0.5.6
Date: Tue, 16 Jan 2024 09:16:05 +0000
Message-ID: <276460.c1893344641@nixpkgs.nixlore.dev>
In-Reply-To: <276460@nixpkgs.nixlore.dev>
References: <276460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276460#issuecomment-1893344641
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

easyeffects has an integration with DeepFilterNet based on the LADSPA plugin.
Would be nice if the integration could be implemented in this PR as it should be pretty straightforward.
The package probably only needs to be added to `buildInputs` like it was done for `rznnoise` & `speexdsp`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/easyeffects/default.nix
