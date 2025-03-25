From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking bug for code-cursor 0.45.14 -> current
Date: Tue, 25 Mar 2025 18:36:37 +0000
Message-ID: <392555.c2752195813@nixpkgs.nixlore.dev>
In-Reply-To: <392555@nixpkgs.nixlore.dev>
References: <392555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392555#issuecomment-2752195813
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self. 

Things to watch for in the Linux build: 
1. Need to set `ELECTRON_OZONE_PLATFORM_HINT=auto cursor`
2. Whether the keymapping files are still missing.
