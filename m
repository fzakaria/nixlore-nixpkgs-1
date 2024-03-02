From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add assertions for migration to `extraConfig`/`configPackages`
Date: Sat, 02 Mar 2024 20:03:50 +0000
Message-ID: <291946.c1974894764@nixpkgs.nixlore.dev>
In-Reply-To: <291946@nixpkgs.nixlore.dev>
References: <291946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291946#issuecomment-1974894764
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add this to the backwards incompatible changes section in the release notes?

I ran into this issue and checked the release notes, but I was unable to figure out how to use the new option, since `man configuration.nix` did not contain the referenced option (yet), since I wasn't able to build a nixos configuration containing that option :sweat_smile: 

I did find this commit, which would help others experiencing the same.
