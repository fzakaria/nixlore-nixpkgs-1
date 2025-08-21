From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add option to download models at build time
Date: Thu, 21 Aug 2025 11:26:25 +0000
Message-ID: <418967.c3210128112@nixpkgs.nixlore.dev>
In-Reply-To: <418967@nixpkgs.nixlore.dev>
References: <418967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418967#issuecomment-3210128112
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'd be a bit worried about is the stability of the fetching over time with your custom script. Is there no way to trick ollama itself into performing the fetch? This way the fetching logic updates with upstream over time, instead of us having to keep programming new logic as their API changes @ners
