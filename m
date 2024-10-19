From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-v2v: init at 2.6.0
Date: Sat, 19 Oct 2024 14:23:08 +0000
Message-ID: <346205.rc1807358167@nixpkgs.nixlore.dev>
In-Reply-To: <346205.patch.a3ab6a103f4c@nixpkgs.nixlore.dev>
References: <346205@nixpkgs.nixlore.dev> <346205.patch.a3ab6a103f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346205#discussion_r1807358167
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  PKG_CONFIG_BASH_COMPLETION_COMPLETIONSDIR = "${placeholder "out"}/share/bash-completion/completions";
> +
> +  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
> +
> +  meta = {
> +    homepage = "https://github.com/libguestfs/virt-v2v";
> +    description = "Virt-v2v converts guests from foreign hypervisors to run on KVM";

`s/Virt-v2v converts/Convert/`

Ref. https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-description
