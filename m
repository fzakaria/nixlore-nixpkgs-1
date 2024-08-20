From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: init at 3.1.1
Date: Tue, 20 Aug 2024 10:16:31 +0000
Message-ID: <333514.c2298498319@nixpkgs.nixlore.dev>
In-Reply-To: <333514@nixpkgs.nixlore.dev>
References: <333514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333514#issuecomment-2298498319
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is missing a .desktop file and launching from the command line fails (using proprietary nvidia drivers on Wayland):

```
(ente_auth:126207): Gdk-CRITICAL **: 12:13:56.123: gdk_gl_context_make_current: assertion 'GDK_IS_GL_CONTEXT (context)' failed

** (ente_auth:126207): WARNING **: 12:13:56.123: Failed to initialize GLArea: No GL implementation is available

** (ente_auth:126207): WARNING **: 12:13:56.124: gtk.dart: failed to call method: No engine to send to

** (ente_auth:126207): WARNING **: 12:13:56.127: gtk.dart: failed to call method: No engine to send to
```

Edit: works with Xwayland, will check if I can build and run it from source on Wayland
