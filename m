From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 02:06:38 +0000
Message-ID: <289108.c1947647835@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947647835
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Samasaur1 sorry, it seems `gpuBuildLibs` wasn't updating `ollama`'s attributes because it's optional on `gpuIsEnabled`, which I forgot to update to include building on darwin. It was my oversight.
