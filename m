From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: initial cleanup for 24.11
Date: Tue, 22 Oct 2024 10:15:23 +0000
Message-ID: <346059.rc1810439787@nixpkgs.nixlore.dev>
In-Reply-To: <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
References: <346059@nixpkgs.nixlore.dev> <346059.patch.29f24780ac0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346059#discussion_r1810439787
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -138,63 +135,59 @@
> [...]
> -- [obs-studio](https://obsproject.com/), Free and open source software for video recording and live streaming. Available as [programs.obs-studio.enable](#opt-programs.obs-studio.enable).
> +- [obs-studio](https://obsproject.com/), a free and open source software for video recording and live streaming. Available as [programs.obs-studio](#opt-programs.obs-studio.enable).
>  
> -- [Veilid](https://veilid.com), a headless server that enables privacy-focused data sharing and messaging on a peer-to-peer network. Available as [services.veilid](#opt-services.veilid.enable).
> +- [Veilid](https://veilid.com), a privacy-focused, headless server for data sharing and messaging on a peer-to-peer network. Available as [services.veilid](#opt-services.veilid.enable).
>  
> -- [Fedimint](https://github.com/fedimint/fedimint), a module based system for building federated applications (Federated E-Cash Mint). Available as [services.fedimintd](#opt-services.fedimintd).
> +- [Fedimint](https://github.com/fedimint/fedimint), a module based system for building federated applications (Federated E-Cash Mint). Available as [services.fedimintd](#opt-services.fedimintd.enable).

> bad local reference, id #opt-services.fedimintd.enable not known

https://github.com/NixOS/nixpkgs/actions/runs/11451771665/job/31861545904?pr=346059#step:5:137

Getting this error because [the appendix page for fedimintd](https://nixos.org/manual/nixos/unstable/options#opt-services.fedimintd) doesn't have the `.enable` bit.

A few loosely related notes:
1. Is there no convention for this? Having or not having `.enable` (AFAIK that appendix is auto generated, so it should have some consistency)
2. IIRC the hyperlinks for module options are auto-filled by nixos-render-docs, so we probably don't need to specify that anywhere? Would need confirmation on this.
