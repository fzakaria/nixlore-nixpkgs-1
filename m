From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 13:59:07 +0000
Message-ID: <356477.rc2063724856@nixpkgs.nixlore.dev>
In-Reply-To: <356477.patch.e19d0c2f38a0@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.patch.e19d0c2f38a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2063724856
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -345,8 +345,8 @@
>  ## Other Notable Changes {#sec-nixpkgs-release-25.05-notable-changes}
>  
>  - `i18n` module improvements:
> -  - `i18n.extraLocales` should now be the preferred way to install additional locales. 
> -  - `i18n.supportedLocales` is now considered an implementation detail and will be hidden from the documentation. But the option will still continue to work.

Could you please squash this commit?
