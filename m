From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Fri, 21 Mar 2025 19:18:24 +0000
Message-ID: <378980.r2707033548@nixpkgs.nixlore.dev>
In-Reply-To: <378980@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#pullrequestreview-2707033548
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This fails to start on GNOME. Not too sure why

```
./results/exiled-exchange-2-x86_64-linux/bin/exiled-exchange-2
hook_thread_proc [101]: Could not set thread priority 49 for thread 0x7F0784E2F6C0!
load_input_helper [1827]: XkbGetKeyboard failed to locate a valid keyboard!
APPIMAGE env is not defined, current application is not an AppImage
```
