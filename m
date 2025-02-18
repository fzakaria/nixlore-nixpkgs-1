From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: pin ffmpeg to 4.x to fix VAAPI
Date: Tue, 18 Feb 2025 18:19:58 +0000
Message-ID: <367290.c2666528394@nixpkgs.nixlore.dev>
In-Reply-To: <367290@nixpkgs.nixlore.dev>
References: <367290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367290#issuecomment-2666528394
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for bringing this to my attention. It appears that the VAAPI hardware video decoding support with newer FFmpeg is a single patch that can be cherry-picked cleanly, so I opted to do that: https://github.com/NixOS/nixpkgs/pull/383161
