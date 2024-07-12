From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ffmpeg_5: drop
Date: Fri, 12 Jul 2024 18:23:52 +0000
Message-ID: <326618.c2226144652@nixpkgs.nixlore.dev>
In-Reply-To: <326618@nixpkgs.nixlore.dev>
References: <326618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326618#issuecomment-2226144652
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the parsec-bin version that is currently on nixpkgs does not support ffmpeg_6 and above yet. I have already poked upstream to bump their package to atleast -94 (introduces ffmpeg 6 support), which they said they will do soon. Due to their auto update mechanism you could use the newer one after the client decides to update. I put this on hold until they bump the base version above that.

Also the libav and cuda issues can be ignored, they are caused due to parsec querying all versions and picking whatever works.
