From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: init at 0.29.2
Date: Tue, 28 Nov 2023 18:19:28 +0000
Message-ID: <270664.c1830428642@nixpkgs.nixlore.dev>
In-Reply-To: <270664@nixpkgs.nixlore.dev>
References: <270664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270664#issuecomment-1830428642
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is due to your packaging or the program itself, but on plasma5 wayland when I open the binary it stays like this:
![Screenshot_20231128_151303](https://github.com/NixOS/nixpkgs/assets/150680976/35d1a840-604a-4301-8c5c-8a7801920720)
It gives me these errors on the terminal:
```
Gtk-Message: 15:12:50.426: Failed to load module "colorreload-gtk-module"
Gtk-Message: 15:12:50.427: Failed to load module "window-decorations-gtk-module"
Could not determine the accessibility bus address
Gtk-Message: 15:12:50.516: Failed to load module "colorreload-gtk-module"
Gtk-Message: 15:12:50.516: Failed to load module "window-decorations-gtk-module"
Cannot get default EGL display: EGL_BAD_PARAMETER
Cannot create EGL sharing context: invalid display (last error: EGL_SUCCESS)

(WebKitWebProcess:225599): Gdk-ERROR **: 15:12:50.562: The program 'WebKitWebProcess' received an X Window System error.
This probably reflects a bug in the program.
The error was '167'.
  (Details: serial 178 error_code 167 request_code 150 (unknown) minor_code 21)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the GDK_SYNCHRONIZE environment
   variable to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

Also I noticed that even though you're setting the platform-hint to auto the app opens on a xwayland window.
