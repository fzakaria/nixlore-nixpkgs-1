From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: init at 0-unstable-2024-10-13
Date: Tue, 22 Oct 2024 05:23:10 +0000
Message-ID: <348336.c2428284617@nixpkgs.nixlore.dev>
In-Reply-To: <348336@nixpkgs.nixlore.dev>
References: <348336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348336#issuecomment-2428284617
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This still doesn't seem to work with: `linux-wallpaperengine <workshop_id>`
> > ```
> > # linux-wallpaperengine 3135696887
> > [1021/223143.093652:WARNING:resource_util.cc(94)] Please customize CefSettings.root_cache_path for your application. Use of the default value may lead to unintended process singleton behavior.
> > Cannot find workshop directory for steam app 431960 and content 3135696887
> > terminate called after throwing an instance of 'std::runtime_error'
> >   what():  Cannot find workshop directory for steam app 431960 and content 3135696887
> > src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> > 
> > src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> > 
> > src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> > 
> > src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> > 
> > src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
> > 
> > [0100/000000.413098:WARNING:sandbox_linux.cc(400)] InitializeSandbox() called with multiple threads in process gpu-process.
> > zsh: IOT instruction (core dumped)  linux-wallpaperengine 3135696887
> > ```
>
> Is steam and wallpaper engine installed?

I was under the impression that this is now a standalone app and doesn't rely on steam anymore (I haven't used the app in a few years).
I will correctly setup up wallpaperengine on steam and give this another try. Thanks and sorry for the confusion.
