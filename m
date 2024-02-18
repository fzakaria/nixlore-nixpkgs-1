From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Sun, 18 Feb 2024 20:07:28 +0000
Message-ID: <289108.c1951432055@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1951432055
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig do you have any idea/suggestion for what that means for this particular pull request? I'm not too familiar with nix, ollama, or llama.cpp, so I'm afraid any implications of what you said are somewhat lost on me.

Are you suggesting that it would be possible to skip building llama.cpp using ollama's build script, and instead expose libraries built with nix? Or something else? Try to get upstream ollama to not use the dynamic library selection anymore?
