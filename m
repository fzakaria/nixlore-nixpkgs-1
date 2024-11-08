From: "jbmikk" <jbmikk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Fri, 08 Nov 2024 17:42:05 +0000
Message-ID: <340196.c2465412689@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2465412689
X-GitHub-Login: jbmikk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spikebike setting `LIBVA_DRIVER_NAME="vdpau" ` fixed my Steam client on a similar set up to yours.
