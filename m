From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: rework highlights section
Date: Sun, 18 May 2025 10:35:46 +0000
Message-ID: <408325.rc2094475886@nixpkgs.nixlore.dev>
In-Reply-To: <408325.patch.8ae93090316c@nixpkgs.nixlore.dev>
References: <408325@nixpkgs.nixlore.dev> <408325.patch.8ae93090316c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408325#discussion_r2094475886
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -1,15 +1,15 @@
> -# Nixos 25.05 (“Warbler”, 2025.05/??) {#sec-release-25.05}
> +# NixOS 25.05 (“Warbler”, 2025.05/??) {#sec-release-25.05}
> 
>  ## Highlights {#sec-release-25.05-highlights}
> 
> +In addition to numerous improvements to NixOS modules and general improvemnts, this release has the following highlights:

This sounds a little off "numerous improvements to NixOS modules and general improvements" (typo here btw). 

Maybe something like:

```
Alongside many enhancements to NixOS modules and general system improvements, this release features the following highlights:
```

to address the awkward phrasing.
