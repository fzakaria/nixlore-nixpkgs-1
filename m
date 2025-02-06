From: "raj-magesh" <raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: python3.12-torch is marked as broken, refusing to evaluate.
Date: Thu, 06 Feb 2025 01:51:33 +0000
Message-ID: <379354.c2638514366@nixpkgs.nixlore.dev>
In-Reply-To: <379354@nixpkgs.nixlore.dev>
References: <379354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379354#issuecomment-2638514366
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to run this with `nixpkgs.config.rocmSupport = true;` and I'm getting the same error: `Package ‘python3.12-torch-2.5.1’ in /nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source/pkgs/development/python-modules/torch/default.nix:667 is marked as broken, refusing to evaluate.` 

@khaneliman Do you expect that [this draft PR](https://github.com/NixOS/nixpkgs/pull/367695) which packages `rocmPackages.hipblaslt` will unbreak it?
