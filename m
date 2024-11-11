From: "shishkin" <shishkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift
Date: Mon, 11 Nov 2024 06:56:56 +0000
Message-ID: <327836.c2467377579@nixpkgs.nixlore.dev>
In-Reply-To: <327836@nixpkgs.nixlore.dev>
References: <327836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327836#issuecomment-2467377579
X-GitHub-Login: shishkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm glad that swift now builds on hydra. However I'm still confused because when I update my flake with unstable nixpkgs channel, my config still needs to build swift from source and can't find a cached binary (in this case swift-5.8 for aarch64-darwin). What am I still missing?
