From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwjs: process_memory_range.cc(75) read out of range
Date: Tue, 11 Mar 2025 12:33:43 +0000
Message-ID: <387111.c2714011516@nixpkgs.nixlore.dev>
In-Reply-To: <387111@nixpkgs.nixlore.dev>
References: <387111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387111#issuecomment-2714011516
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest trying to use software rendering to see if it's an issue with NVIDIA.

You'll need the Mesa drivers installed. Then you can run nwjs with the environment variable `LIBGL_ALWAYS_SOFTWARE=1`
