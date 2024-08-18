From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: unstable-2024-07-05 -> 4.1.2
Date: Sun, 18 Aug 2024 11:35:57 +0000
Message-ID: <335546.rc1720956513@nixpkgs.nixlore.dev>
In-Reply-To: <335546.patch.6a565a077f6b@nixpkgs.nixlore.dev>
References: <335546@nixpkgs.nixlore.dev> <335546.patch.6a565a077f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335546#discussion_r1720956513
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +34,8 @@ in {
>        capabilities = "cap_sys_nice+ep";

Can you remove/comment out this cap sys nice section? it has to be removed at the moment because it breaks desktop portal capture (pipewire). It's mentioned here: https://git.dec05eba.com/gpu-screen-recorder/tree/extra/meson_post_install.sh#n7
