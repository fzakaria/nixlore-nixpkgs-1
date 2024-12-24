From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Tue, 24 Dec 2024 21:36:30 +0000
Message-ID: <344875.c2561462060@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2561462060
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rwolfson Still the same issue:

```
❯ ./result/bin/workspacesclient 
Gtk-Message: 22:34:14.461: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init
Gtk-Message: 22:34:15.288: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init
thread 'main' panicked at 'failed to execute process: Os { code: 2, kind: NotFound, message: "No such file or directory" }', /codebuild/output/src646392327/src/git-codecommit.us-west-2.amazonaws.com/v1/repos/SoloClient/src/linux/client/src/action_handlers.rs:59:10
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

Are you able to get it working on Arch?
