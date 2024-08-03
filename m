From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Sat, 03 Aug 2024 14:25:14 +0000
Message-ID: <331795.c2266730325@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2266730325
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and regarding ninja, AFAIK it might not actually speed up the build compared to gnumake, ninja's strength is incremental compilation, not from scratch.
