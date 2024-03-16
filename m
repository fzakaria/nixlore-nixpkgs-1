From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Sat, 16 Mar 2024 16:46:21 +0000
Message-ID: <264621.c2002042811@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-2002042811
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@programotuojes jellyfin-ffmpeg is separate from ffmpeg. It's a variant of ffmpeg_6-full. If you need VPL in jellyfin, you need to override `jellyfin-ffmpeg`. Please also note that you should also use overlays rather than packageOverrides.
