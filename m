From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: remove package
Date: Thu, 16 May 2024 21:19:47 +0000
Message-ID: <311888.rc1604054340@nixpkgs.nixlore.dev>
In-Reply-To: <311888.rc1604039457@nixpkgs.nixlore.dev>
References: <311888@nixpkgs.nixlore.dev> <311888.rc1604039457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311888#discussion_r1604054340
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -237,6 +237,7 @@ mapAliases ({
>    dart_stable = dart; # Added 2020-01-15
>    dart-sass-embedded = throw "dart-sass-embedded has been removed from nixpkgs, as is now included in Dart Sass itself.";
>    dat = nodePackages.dat;
> +  dbeaver = throw "'dbeaver' has been removed, as it was broken and outdated"; # Added 2024-05-15

Glad to hear it! I've amended the message to indicate the replacement.

I'm not keen on (silently) redirecting to the new `-bin` package, since it's not compiled from source, and thus may be undesirable for some people, for one reason or another. It's also not technically the same package.
