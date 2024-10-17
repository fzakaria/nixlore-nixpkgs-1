From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate requires ffmpeg-full
Date: Thu, 17 Oct 2024 09:33:58 +0000
Message-ID: <344114.c2419039458@nixpkgs.nixlore.dev>
In-Reply-To: <344114@nixpkgs.nixlore.dev>
References: <344114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344114#issuecomment-2419039458
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this some more, I don't think frigate should depend on ffmpeg-full by default. ffmpeg-headless shouldn't have CUDA support either if it means pulling in LLVM.

NVIDIA doesn't play nice with the rest of the industry and requires users to user their own bloated proprietary crap. If Nvidia can't offer a bearable solution here, that's their problem.  

If people really want to buy GPUs from such a company, they should be expected to feel the pain of configuring their environment accordingly.

For that to be viable, there should be an option which controls the ffmpeg package used in fragate where the user could then pass ffmpeg-full or a more minimal custom override.
