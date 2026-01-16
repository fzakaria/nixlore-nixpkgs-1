From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Fri, 16 Jan 2026 12:35:06 +0000
Message-ID: <363533.c3759838250@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-3759838250
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, getty-generator supports spawning additional gettys based on kernel command lines that were not originally connected to the kernel console. And supports spawning PTS and gettys for nspawn-containers. Which this commit breaks.

Uhm, is there a way to have both the ability to disable virtual consoles while not breaking containers? I think disabling the linux vts is a reasonable thing to ask.
