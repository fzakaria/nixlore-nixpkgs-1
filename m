From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg` -> `frei0r` -> `opencv` -> `ffmpeg` circular dependency
Date: Fri, 26 Jul 2024 15:00:41 +0000
Message-ID: <330181.c2252951442@nixpkgs.nixlore.dev>
In-Reply-To: <330181@nixpkgs.nixlore.dev>
References: <330181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330181#issuecomment-2252951442
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats one of the reasons why we have multiple ffmpeg tiers (another one would be size), and this is just one of a few dependencie circles ffmpeg is involved in another one would be chromaprint.
