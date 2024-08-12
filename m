From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: 1.20.5+ of minecraft (java 21) cannot locate libpipewire-0.3.so.0 (openal)
Date: Mon, 12 Aug 2024 13:15:06 +0000
Message-ID: <330154.c2283957101@nixpkgs.nixlore.dev>
In-Reply-To: <330154@nixpkgs.nixlore.dev>
References: <330154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330154#issuecomment-2283957101
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to be built by hydra first: https://nixpk.gs/pr-tracker.html?pr=330394

It has not been backported to stable at the time of writing
