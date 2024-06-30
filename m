From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 30 Jun 2024 22:47:49 +0000
Message-ID: <268378.rc1660322598@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.df48d10e6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1660322598
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/comfyui.nix b/nixos/modules/services/web-apps/comfyui.nix

Hi! I just want to mention that this is quite a hefty (almost overwhelming 🙃) PR and personally I haven't even got around to read most of the diff. There is a lot to review if we wish to ensure that this is maintainable and will actually stay in Nixpkgs long-term. I would like this PR to see its logical conclusion, and to be honest I think that you'd speed the process up if you split this into smaller chunks (e.g. a PR for the package, a PR for the module)
