From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GStreamer 1.23.X unstable development release
Date: Thu, 15 Feb 2024 15:16:53 +0000
Message-ID: <287252.c1946302925@nixpkgs.nixlore.dev>
In-Reply-To: <287252@nixpkgs.nixlore.dev>
References: <287252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287252#issuecomment-1946302925
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For you, the best solution would be to create flake.nix in rootdir of go-gst for packaging the project itself, then outputing two packages - go-gst with regular, nixpkgs upstream gstreamer and another package that has gst with overriden version+src in buildInputs

*but thats offtopic*

regarding OBS, I'll experiment when I'll have some free time and just paste here a drop-in overlay for obs-vaapi but no guarantees here
