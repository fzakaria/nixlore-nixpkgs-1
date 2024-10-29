From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Tue, 29 Oct 2024 10:33:46 +0000
Message-ID: <351790.c2443841348@nixpkgs.nixlore.dev>
In-Reply-To: <351790@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#issuecomment-2443841348
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great investigation of the issue 😄 

I tried running `nixpkgs-review` with the latest changes and it went fine for about 3 hours or so, but eventually my computer ran out of memory and was barely usable (I have 32 GB available but that was not enough), so I canceled the run. It seems that many Python packages needed to be rebuilt.
