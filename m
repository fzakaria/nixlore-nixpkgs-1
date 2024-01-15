From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeimage: mark with `knownVulnerabilties`
Date: Mon, 15 Jan 2024 05:25:09 +0000
Message-ID: <280835.c1891322901@nixpkgs.nixlore.dev>
In-Reply-To: <280835@nixpkgs.nixlore.dev>
References: <280835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280835#issuecomment-1891322901
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freeimage is an optional dependency of `dtkgui` for RAW image support，which is not a necessary feature

but `deepin-album` and `image-editor`（used by `deepin-image-viewer`/`deepin-camera`/`deepin-screen-recorder`）still can't compile without freeimage， they are not necessary components of the desktop environment and allow not be installed by default.
