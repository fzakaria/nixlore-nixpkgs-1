From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] WIP Add teamtalk5
Date: Wed, 19 Feb 2025 17:41:30 +0000
Message-ID: <376817.c2669334752@nixpkgs.nixlore.dev>
In-Reply-To: <376817@nixpkgs.nixlore.dev>
References: <376817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376817#issuecomment-2669334752
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I try to run the binary normally I still get
> 
> ```
> qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> zsh: IOT instruction (core dumped)  nix run .\#teamtalk5 --impure
> ```

If you're on wayland you may need to install `qtwayland` separately.
Also I believe your force-push may have been empty somehow, which GH believes means you want to close a PR - though you're welcome to create a new PR.
