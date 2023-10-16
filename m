From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.11.2
Date: Mon, 16 Oct 2023 10:02:36 +0000
Message-ID: <261276.c1764136292@nixpkgs.nixlore.dev>
In-Reply-To: <261276@nixpkgs.nixlore.dev>
References: <261276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261276#issuecomment-1764136292
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@soyouzpanda any suggestion on how to test this ?

```
[nix-shell:~/.cache/nixpkgs-review/pr-261276-3]$ ./results/emulationstation/bin/emulationstation 
Oct 16 21:01:34 lvl0: 	Error - File type unknown!
Segmentation fault (core dumped)

```
