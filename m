From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sat, 05 Oct 2024 18:04:20 +0000
Message-ID: <339874.rc1788655040@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1788655040
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +40,36 @@ in {
>        capabilities = "cap_sys_nice+ep";
>        source = "${package}/bin/gpu-screen-recorder";
>      };
> +    systemd.services.gpu-screen-recorder = {

Could you add an option to enable/disable the service?
