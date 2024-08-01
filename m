From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjfx{11,17,21,22}: pin to FFmpeg 6
Date: Thu, 01 Aug 2024 13:45:12 +0000
Message-ID: <331522.c2263098453@nixpkgs.nixlore.dev>
In-Reply-To: <331522@nixpkgs.nixlore.dev>
References: <331522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331522#issuecomment-2263098453
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is to just disable ffmpeg for older versions and see if someone complains about them. From my experience nobody cares too much about OpenJfx, but if there is someone that comes and complains we have two alternatives:
- Try to run the program in a newer version of OpenJfx
- Backport the patches
