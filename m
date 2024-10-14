From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: fails to launch
Date: Mon, 14 Oct 2024 14:50:33 +0000
Message-ID: <348345.c2411491137@nixpkgs.nixlore.dev>
In-Reply-To: <348345@nixpkgs.nixlore.dev>
References: <348345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348345#issuecomment-2411491137
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I get this on aarch64-linux:
```
(localsend_app:216761): Gtk-WARNING **: 07:48:26.625: Theme parsing error: gtk.css:6691:68: Invalid name of pseudo-class
Gdk-Message: 07:48:26.699: Unable to load nw-resize from the cursor theme
Gdk-Message: 07:48:26.699: Unable to load n-resize from the cursor theme
Gdk-Message: 07:48:26.699: Unable to load ne-resize from the cursor theme
Gdk-Message: 07:48:26.699: Unable to load w-resize from the cursor theme
Gdk-Message: 07:48:26.699: Unable to load e-resize from the cursor theme
Gdk-Message: 07:48:26.699: Unable to load sw-resize from the cursor theme
Gdk-Message: 07:48:26.699: Unable to load s-resize from the cursor theme
Gdk-Message: 07:48:26.699: Unable to load se-resize from the cursor theme
```

If I launch with `GTK_DEBUG=interactive`, go into `MyApplication`, find the window object in properties, and then go into the properties and toggle `visible` to `true` then the window shows up.
