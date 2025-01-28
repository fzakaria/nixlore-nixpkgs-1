From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dm-media-converter: init at 2.5.5
Date: Tue, 28 Jan 2025 21:21:15 +0000
Message-ID: <373921.rc1932873495@nixpkgs.nixlore.dev>
In-Reply-To: <373921.rc1929800657@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev> <373921.rc1929800657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921#discussion_r1932873495
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dm-media-converter/default.nix b/pkgs/applications/video/dm-media-converter/default.nix

You also need to add numactl to the argument list at the start. Other than that it looks good.
