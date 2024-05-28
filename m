From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] android-studio-full: init
Date: Tue, 28 May 2024 06:46:59 +0000
Message-ID: <315233.rc1616682096@nixpkgs.nixlore.dev>
In-Reply-To: <315233.patch.7f03a67b0b4f@nixpkgs.nixlore.dev>
References: <315233@nixpkgs.nixlore.dev> <315233.patch.7f03a67b0b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315233#discussion_r1616682096
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -515,8 +515,11 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
>    - can now be used to disable the upstream fallback servers entirely by setting it to `[]`
>    - to get previous behaviour of upstream defaults, set it to `null`
>    - default value has changed from `[]` to `null`, in order to preserve default behaviour
> +  - can now be used to disable the upstream fallback servers entirely by setting it to an empty list. To get the previous behaviour of the upstream defaults set it to null, the new default, instead.
>  
> -can now be used to disable the upstream fallback servers entirely by setting it to an empty list. To get the previous behaviour of the upstream defaults set it to null, the new default, instead.

I don't know what was up with this but the random place I chose to enter the changelog entry had this formatting mistake.
