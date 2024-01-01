From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Mon, 01 Jan 2024 23:09:26 +0000
Message-ID: <277935.c1873518077@nixpkgs.nixlore.dev>
In-Reply-To: <277935@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#issuecomment-1873518077
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really confused, in the shell resulting from `nixpkgs-review pr 277935` gprename crashes, I can't figure out how to reproduce the crash with the normal build package. I:
- rebased to current master
- started gprename with an empty environment like this: 
`env --ignore-environment WAYLAND_DISPLAY=$WAYLAND_DISPLAY DISPLAY=$DISPLAY HOME=$HOME result/bin/gprename`

What else could be the cause?
