From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 01 May 2025 02:41:43 +0000
Message-ID: <327982.c2843955887@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2843955887
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Browsers take a ton of resources to build and would be a huge job on hydra so nixpkgs is especially hesitant about adding new browsers

This could be pretty easily addressed by setting `hydraPlatforms = [ ]` if it ever becomes the only remaining blocker. (2) is definitely the main issue though.
