From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS Studio fails to use lossless audio
Date: Sun, 17 Nov 2024 14:30:11 +0000
Message-ID: <356683.c2481288893@nixpkgs.nixlore.dev>
In-Reply-To: <356683@nixpkgs.nixlore.dev>
References: <356683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356683#issuecomment-2481288893
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding `obs-studio` to use `ffmepg_6` fixes the recording.
