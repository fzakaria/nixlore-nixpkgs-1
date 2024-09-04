From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2411: warn about upcoming macOS version requirement
Date: Wed, 04 Sep 2024 12:22:24 +0000
Message-ID: <338695.rc1743680659@nixpkgs.nixlore.dev>
In-Reply-To: <338695.patch.f1c3597d9502@nixpkgs.nixlore.dev>
References: <338695@nixpkgs.nixlore.dev> <338695.patch.f1c3597d9502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338695#discussion_r1743680659
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -4,6 +4,12 @@
>  
>  ## Highlights {#sec-release-24.11-highlights}
>  
> +- **This will be the latest version of Nixpkgs to support macOS 10.12 (Sierra).**

```suggestion
- **This will be the last version of Nixpkgs to support macOS 10.12 (Sierra).**
```
Typo? I don't think *latest* can be used to denote the last iteration of something that has ended.
