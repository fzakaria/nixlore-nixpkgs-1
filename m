From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: 20230918 -> 20231117
Date: Sat, 18 Nov 2023 12:09:32 +0000
Message-ID: <268177.c1817491524@nixpkgs.nixlore.dev>
In-Reply-To: <268177@nixpkgs.nixlore.dev>
References: <268177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268177#issuecomment-1817491524
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MayNiklas I removed the local cudaSupport flag in favor of the nixpkgs-wide one, that its dependencies rely on. I hope that's fine.

I personally benefit from individual CUDA options:
When working on my whisper project, by only enabling CUDA for the whisper library instead of all of nixpkgs, I was able to reduce the packages closure size from 18GB to around half the size without hurting it's performance.

That being said: If you think it better fits the nix ecosystem - great!
You are way deeper into the details than I am so I totally trust on that!
Especially with the simplified state of the whisper package, simply overriding torch will also work so I have to agree: we don't NEED the CUDA option 👍
