From: "nyawox" <nyawox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Wed, 15 Jan 2025 13:59:56 +0000
Message-ID: <347350.c2592932204@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-2592932204
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've opened #374068 that adds `desktop_proxy` to `$out/bin`
and exposes `com.8bit.bitwarden.json` to `$out/lib/mozilla/native-messaging-hosts/com.8bit.bitwarden.json` so the user can symlink to their home directory
