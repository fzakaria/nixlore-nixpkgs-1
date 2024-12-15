From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Sun, 15 Dec 2024 01:23:25 +0000
Message-ID: <347350.c2543402142@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-2543402142
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to include the `lib/mozilla/native-messaging-host/com.8bit.bitwarden.json` file in the `bitwarden-desktop` package, so users could optionally use `programs.firefox.nativeMessagingHosts.packages` to install it into Firefox?

Context: Currently I do not have a `com.8bit.bitwarden.json` file anywhere, not in the Nix store and not in my home directory, cf. https://github.com/NixOS/nixpkgs/issues/344073#issuecomment-2543386302.
