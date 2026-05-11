From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: Biometric login not supported
Date: Mon, 11 May 2026 23:20:37 +0000
Message-ID: <371479.c4425938968@nixpkgs.nixlore.dev>
In-Reply-To: <371479@nixpkgs.nixlore.dev>
References: <371479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371479#issuecomment-4425938968
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `~/.mozilla` must already exist before opening bitwarden-desktop, so that bitwarden-desktop can pass it's check to automatically install the native-messaging-hosts file. See code bitwarden code [here](https://github.com/bitwarden/clients/blob/c6169432bb1c157a6ca67ed3c8d40406c0d4bc73/apps/desktop/src/main/native-messaging.main.ts#L183-L210) (it's still the same in main but a little less clear).

I can confirm.  This was supposed to be fixed by https://github.com/NixOS/nixpkgs/pull/425477, but it's actually not, see also https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-4313149990.
