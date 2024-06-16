From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: remove rocblas override
Date: Sun, 16 Jun 2024 14:20:34 +0000
Message-ID: <320202.c2171686298@nixpkgs.nixlore.dev>
In-Reply-To: <320202@nixpkgs.nixlore.dev>
References: <320202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320202#issuecomment-2171686298
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that is most unfortunate.

I am a little more in favor of this now, considering that at least your gpu works correctly, and it would enable many more people to use ollama-rocm. However, I am still worried that some people would find their gpu no longer being detected and used.

Would it be possible to automate building rocblas locally (say on my machine, once it's fixed) every unstable update, and upload it to the nix cache, thus bypassing hydra's build requirements?
