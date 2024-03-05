From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: Enable ffmpeg support in tools when ffmpegSupport is enabled
Date: Tue, 05 Mar 2024 18:28:16 +0000
Message-ID: <293549.c1979388811@nixpkgs.nixlore.dev>
In-Reply-To: <293549@nixpkgs.nixlore.dev>
References: <293549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293549#issuecomment-1979388811
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will only enable ffmpeg support in the tool if ffmpeg support is already enabled (which it usually isn't). I think it's fine.
