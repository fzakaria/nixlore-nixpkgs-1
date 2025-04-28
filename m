From: "tscolari" <tscolari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vanta Agent
Date: Mon, 28 Apr 2025 16:51:34 +0000
Message-ID: <327619.c2835881280@nixpkgs.nixlore.dev>
In-Reply-To: <327619@nixpkgs.nixlore.dev>
References: <327619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327619#issuecomment-2835881280
X-GitHub-Login: tscolari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paholg thanks for sharing!
I eventually managed to make it work with distrobox, but I had to do some steps manually during the installation. 
Now I'm exploring now another solution based on the links I followed from this thread:
https://github.com/tscolari/nixpkgs/tree/main/pkgs/vanta (is my current iteration)
It seems to be working, the only error I get from `doctor` right now is that it fails to fetch the target version 🤔
