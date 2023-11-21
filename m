From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interaction between the accelerator back-end (CUDA and ROCm) support flags
Date: Tue, 21 Nov 2023 22:54:05 +0000
Message-ID: <268919.c1821826211@nixpkgs.nixlore.dev>
In-Reply-To: <268919@nixpkgs.nixlore.dev>
References: <268919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268919#issuecomment-1821826211
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>could mean "enable rocm in every package that supports it, and build cuda too if that's possible"

To be really honest, that seems a bit useless because 99.999999999% of users aren't going to have both AMD and NVIDIA GPUs on their system.
Despite it's arguable uselessness though, we should definitely prioritize-by-order.
I like this idea a lot.
