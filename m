From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusesoc: Updated to 2.4.3
Date: Wed, 24 Sep 2025 10:52:34 +0000
Message-ID: <419605.rc2375371196@nixpkgs.nixlore.dev>
In-Reply-To: <419605.patch.b0663c156750@nixpkgs.nixlore.dev>
References: <419605@nixpkgs.nixlore.dev> <419605.patch.b0663c156750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419605#discussion_r2375371196
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -35,6 +35,8 @@
>    of the [4.3 release](https://github.com/netbox-community/netbox/releases/tag/v4.2.0),
>    make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_3;` in your configuration.
>  
> +- `fusesoc` has been updated from `2.2.1` to `2.4.3`. This new version should be completely backwards compatible, but introduces new features such as 'mappings'.

No need for a release notes entry.
