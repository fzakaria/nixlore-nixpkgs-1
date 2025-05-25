From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 07:45:15 +0000
Message-ID: <385143.rc2106116275@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2105998435@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2105998435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106116275
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -6,6 +6,10 @@
>  
>  Alongside many enhancements to NixOS modules and general system improvements, this release features the following highlights:
>  
> +- A `desync` option has been added to the `system.autoUpgrade` module, which allows upgrading the system's channels even when not all installed packages can be built. This works by continuing to track the problematic channel's previous revision, which is used for packages that are broken on the newer revision. Having multiple revisions of a channel can potentially lead to other issues, however many of these can be avoided by using declarative containers. See [`system.autoUpgrade.desync`](options.html#opt-system.autoUpgrade.desync) for more details.

Uhh when I merged, my editor couldn't find the 2511 file yet, was it created after my merge commit? I wanted to use it too, but couldn't when I merged yesterday.

Anyway, with the delays this'll certainly still take, I'll adjust that on the next merge of main before landing, as 2511 will certainly exist by then.
