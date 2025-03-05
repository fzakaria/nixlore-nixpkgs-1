From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-{unwrapped,desktop}: 4.5.0 -> 4.5.1
Date: Wed, 05 Mar 2025 18:40:24 +0000
Message-ID: <387356.c2701772006@nixpkgs.nixlore.dev>
In-Reply-To: <387356@nixpkgs.nixlore.dev>
References: <387356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387356#issuecomment-2701772006
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Draft as currently the binary shows only a completely white screen:
```
[transcaffeine@coffeepot nixpkgs]$ DISPLAY=":0" result/bin/cinny
(process:136981): Gtk-WARNING **: 19:39:07.044: Locale not supported by C library.
        Using the fallback 'C' locale.
** (cinny:136981): WARNING **: 19:39:07.074: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
(process:136994): Gtk-WARNING **: 19:39:07.108: Locale not supported by C library.
        Using the fallback 'C' locale.
Could not create default EGL display: EGL_BAD_PARAMETER. Aborting...
