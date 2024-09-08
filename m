From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 08 Sep 2024 21:58:21 +0000
Message-ID: <324911.rc1749371630@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1749352970@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1749352970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1749371630
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -38,6 +38,19 @@
>    If you experience any issues, please report them.
>    The original Perl script can still be used for now by setting `system.switch.enableNg` to `false`.
>  
> +- The [Xen Hypervisor](https://xenproject.org) is once again available as a virtualisation option under [`virtualisation.xen`](#opt-virtualisation.xen.enable).
> +  - This release includes Xen [4.16.6](https://wiki.xenproject.org/wiki/Xen_Project_4.16_Release_Notes), [4.17.4](https://wiki.xenproject.org/wiki/Xen_Project_4.17_Release_Notes), [4.18.2](https://wiki.xenproject.org/wiki/Xen_Project_4.18_Release_Notes) and [4.19.0](https://wiki.xenproject.org/wiki/Xen_Project_4.19_Release_Notes), as well as support for booting the hypervisor on EFI systems.
> +    ::: {.warning}
> +      Xen 4.16 is due to be **deprecated** on [2024-12-02](https://xenbits.xenproject.org/docs/unstable/support-matrix.html).
> +    :::

#340609
