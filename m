From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 26 Nov 2024 18:16:03 +0000
Message-ID: <341598.rc1859037419@nixpkgs.nixlore.dev>
In-Reply-To: <341598.r2462373162@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.r2462373162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1859037419
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -167,6 +167,8 @@
>  
>  - [Proton Mail bridge](https://proton.me/mail/bridge), a desktop application that runs in the background, encrypting and decrypting messages as they enter and leave your computer. Available as [services.protonmail-bridge](#opt-services.protonmail-bridge.enable).
>  
> +- [crab-hole](https://github.com/LuckyTurtleDev/crab-hole), a cross platform Pi-hole clone written in Rust using hickory-dns/trust-dns. Available as [services.crab-hole](#opt-services.crab-hole.enable).
> +

Now that 24.11 has branched off, you should add this entry to the 25.05 release notes instead
