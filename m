From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python-gpt4all
Date: Tue, 23 Apr 2024 14:09:14 +0000
Message-ID: <306217.c2072417759@nixpkgs.nixlore.dev>
In-Reply-To: <306217@nixpkgs.nixlore.dev>
References: <306217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306217#issuecomment-2072417759
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @polygon @drupol as they both maintain gpt4all.

No idea at all how gpt4all works but for the beginning, I guess this would have to be patched out and pointed at ${pkgs.gpt4all} https://github.com/nomic-ai/gpt4all/blob/main/gpt4all-bindings/python/setup.py#L9-L16
