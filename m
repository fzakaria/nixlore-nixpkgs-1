From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-with-extensions: fix GDB behaviour
Date: Tue, 15 Apr 2025 21:49:25 +0000
Message-ID: <398970.c2807604679@nixpkgs.nixlore.dev>
In-Reply-To: <398970@nixpkgs.nixlore.dev>
References: <398970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398970#issuecomment-2807604679
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still isn't working. 
My current setup causes ghidra to fail to start up.
Maybe the correct approach is to make the gdb script reference the unwrapped ghidra instead
