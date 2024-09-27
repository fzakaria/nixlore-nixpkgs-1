From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate requires ffmpeg-full
Date: Fri, 27 Sep 2024 22:22:36 +0000
Message-ID: <344114.c2380227059@nixpkgs.nixlore.dev>
In-Reply-To: <344114@nixpkgs.nixlore.dev>
References: <344114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344114#issuecomment-2380227059
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`withCuda` is free as, code-wise, only the ffmpeg support code for CUDA is actually built, no linking against the actual CUDA. It's enabled in ffmpeg-full.
