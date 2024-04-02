From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Tue, 02 Apr 2024 08:32:45 +0000
Message-ID: <281710.c2031396521@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-2031396521
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `*-bin` variants of Firefox, whether from `nixpkgs` or from https://github.com/mozilla/nixpkgs-mozilla, are not patched to look in the `$out/lib/mozilla/native-messaging-hosts`

I use `firefox-esr` and `programs.firefox.nativeMessagingHosts.packages = [ pkgs.web-eid-app ];` does not have the desired effect.  The manifest is correctly placed in `$out/lib/mozilla/native-messaging-hosts`, but not sourced by `firefox-esr`.
