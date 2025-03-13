From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: yaak
Date: Thu, 13 Mar 2025 07:16:39 +0000
Message-ID: <341185.c2720203448@nixpkgs.nixlore.dev>
In-Reply-To: <341185@nixpkgs.nixlore.dev>
References: <341185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341185#issuecomment-2720203448
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this patch but starting yaak only shows a white window.
I see the following error output:
```
[2025-03-13][07:13:58][INFO][tauri_app_lib::window] Create new window label=main_0
Gtk-Message: 08:13:58.218: Failed to load module "colorreload-gtk-module"
[2025-03-13][07:13:58][INFO][tauri_app_lib::updates] Checking for updates mode=stable
Gtk-Message: 08:13:58.358: Failed to load module "colorreload-gtk-module"
Could not create default EGL display: EGL_BAD_PARAMETER. Aborting...
```
