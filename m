From: "jasper-war" <jasper-war@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kopia-ui: APPIMAGE env is not defined, current application is not an AppImage
Date: Sun, 13 Apr 2025 18:56:03 +0000
Message-ID: <398299.c2800077078@nixpkgs.nixlore.dev>
In-Reply-To: <398299@nixpkgs.nixlore.dev>
References: <398299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398299#issuecomment-2800077078
X-GitHub-Login: jasper-war
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. You are right, that was not the culprit. 
Setting export XDG_SESSION_TYPE="x11" seems to fix the [27639:0413/204934.734276:ERROR:browser_main_loop.cc(278)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed issue. I am using Wayland nevertheless.
