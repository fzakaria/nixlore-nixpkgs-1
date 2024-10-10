From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ryzen-ppd: A Power Profiles Daemon driver for AMD Ryzen
Date: Thu, 10 Oct 2024 06:17:55 +0000
Message-ID: <347625.rc1794734443@nixpkgs.nixlore.dev>
In-Reply-To: <347625.patch.211d00421c53@nixpkgs.nixlore.dev>
References: <347625@nixpkgs.nixlore.dev> <347625.patch.211d00421c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347625#discussion_r1794734443
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -172,6 +172,8 @@
>  
>  - [Fedimint](https://github.com/fedimint/fedimint), a module based system for building federated applications (Federated E-Cash Mint). Available as [services.fedimintd](#opt-services.fedimintd).
>  
> +- [Ryzen-ppd](https://github.com/xsmile/ryzen-ppd), a power profiles daemon driver for AMD Ryzen laptops. Available as programs.ryzen-ppd.

If anyone knows how I can link the option reference in the end of the sentence to something like `#opt-programs.ryzen-ppd` please let me know. I can't get the manual to build with that link in place and I dunno how to make that reference be valid.
