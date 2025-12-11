From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: fails to launch
Date: Thu, 11 Dec 2025 16:08:45 +0000
Message-ID: <422962.c3642654068@nixpkgs.nixlore.dev>
In-Reply-To: <422962@nixpkgs.nixlore.dev>
References: <422962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422962#issuecomment-3642654068
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My rstudio always kicks out similar errors, but FWIW it is currently working on my system, both unstable and 25.11 versions. `nix shell nixpkgs#rstudio`, eg., gives the following errors before launching normally (I follow unstable). 

```
[558316:1211/090520.568163:ERROR:ui/gl/init/gl_factory.cc:103] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[558316:1211/090520.568879:ERROR:components/viz/service/main/viz_main_impl.cc:184] Exiting GPU process due to errors during initialization
/bin/sh: line 1: /usr/bin/which: No such file or directory
[558365:1211/090520.878461:ERROR:ui/gl/init/gl_factory.cc:103] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[558365:1211/090520.880569:ERROR:components/viz/service/main/viz_main_impl.cc:184] Exiting GPU process due to errors during initialization
[558354:1211/090521.056844:ERROR:gpu/ipc/client/command_buffer_proxy_impl.cc:127] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
```
