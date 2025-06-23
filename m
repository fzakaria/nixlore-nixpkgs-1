From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama: AMD GPU Not Detected Until Manual Service Restart
Date: Mon, 23 Jun 2025 03:21:56 +0000
Message-ID: <419097.c2994782334@nixpkgs.nixlore.dev>
In-Reply-To: <419097@nixpkgs.nixlore.dev>
References: <419097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419097#issuecomment-2994782334
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using the latest unstable version of ollama? If so, I don't see how this problem could be related to #405846.

Maybe ollama is being started before some other service that is necessary to detect or use the GPU? 🤷
