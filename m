From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 14:22:20 +0000
Message-ID: <356477.rc2063773988@nixpkgs.nixlore.dev>
In-Reply-To: <356477.rc2063733336@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.rc2063733336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2063773988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/minimal.section.md b/nixos/doc/manual/configuration/profiles/minimal.section.md
> @@ -1,6 +1,6 @@
>  # Minimal {#sec-profile-minimal}
>  
>  This profile defines a small NixOS configuration. It does not contain any
> -graphical stuff. It's a very short file that sets [](#opt-i18n.supportedLocales)

> The dangling reference will cause the doc builder to fail, because `supportedLocales` is now hidden from the documentation, so it can no longer be referenced.

Fair enough. Thanks for explaining!
