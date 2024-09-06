From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Fri, 06 Sep 2024 11:49:07 +0000
Message-ID: <339874.c2333883058@nixpkgs.nixlore.dev>
In-Reply-To: <339874@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#issuecomment-2333883058
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor Could you take a look?

~~I'm not really sure if this is the proper way to do it...~~

https://github.com/NixOS/nixpkgs/blob/5b1d68c9d72e3c757bd8636e80a597a4fd4e7b0a/nixos/modules/programs/gpu-screen-recorder.nix#L49-L53

Edit: I would imagine this would be a better approach

https://github.com/NixOS/nixpkgs/blob/e8124145144f8db8b3f0a625a4849eac09463be3/nixos/modules/programs/gpu-screen-recorder.nix#L28-L38

https://github.com/NixOS/nixpkgs/blob/e8124145144f8db8b3f0a625a4849eac09463be3/nixos/modules/programs/gpu-screen-recorder.nix#L54-L56
