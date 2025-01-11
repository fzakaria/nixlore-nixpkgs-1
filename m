From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [regression] GNOME 47: XKB `caps:backspace` is broken
Date: Sat, 11 Jan 2025 21:19:22 +0000
Message-ID: <362118.c2585434086@nixpkgs.nixlore.dev>
In-Reply-To: <362118@nixpkgs.nixlore.dev>
References: <362118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362118#issuecomment-2585434086
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another detail that may be insightful is that in the GNOME keyboard layout viewer, clicking on the physical backspace key reveals it is mapped to BackSpace, while clicking on the CapsLock key shows nothing.

On another layout without the option `caps:backspace`, CapsLock shows CapsLock bound on its physical key. This especially is very strange, since it would seem to mean that Caps Lock is unbound but also not, or more likely there's some much deeper issue going on here & the keyboard layout viewer is being misled.
