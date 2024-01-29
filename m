From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Mon, 29 Jan 2024 15:28:20 +0000
Message-ID: <264531.c1914933864@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1914933864
X-GitHub-Login: OleMussmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @OleMussmann do you still have issues with the package from unstable?

Unfortunately yes. Here's the console debug output:

```
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
(rsapi) init loggers
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
15:49:05.342 › Logseq App(0.10.5) Starting... 
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
15:49:05.344 › restore proxy settings {:type "system"}
15:49:05.344 › set proxy to {:type "system"}
[93242:0129/154905.382910:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[93242:0129/154905.382975:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[93242:0129/154905.383094:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[93242:0129/154905.383122:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[93242:0129/154905.383146:ERROR:shared_image_factory.cc(926)] CreateSharedImage: could not create backing.
[93242:0129/154905.383171:ERROR:shared_image_factory.cc(758)] DestroySharedImage: Could not find shared image mailbox
[93242:0129/154905.383209:ERROR:gpu_service_impl.cc(1089)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[93185:0129/154905.388204:ERROR:gpu_process_host.cc(991)] GPU process exited unexpectedly: exit_code=8704
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
[93277:0129/154905.449522:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[93277:0129/154905.449583:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[93277:0129/154905.449701:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[93277:0129/154905.449726:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[93277:0129/154905.449746:ERROR:shared_image_factory.cc(926)] CreateSharedImage: could not create backing.
[93277:0129/154905.449771:ERROR:shared_image_factory.cc(758)] DestroySharedImage: Could not find shared image mailbox
[93277:0129/154905.449808:ERROR:gpu_service_impl.cc(1089)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[93185:0129/154905.454560:ERROR:gpu_process_host.cc(991)] GPU process exited unexpectedly: exit_code=8704
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
[93295:0129/154905.514265:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[93295:0129/154905.514329:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[93295:0129/154905.514463:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[93295:0129/154905.514493:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[93295:0129/154905.514517:ERROR:shared_image_factory.cc(926)] CreateSharedImage: could not create backing.
[93295:0129/154905.514542:ERROR:shared_image_factory.cc(758)] DestroySharedImage: Could not find shared image mailbox
[93295:0129/154905.514580:ERROR:gpu_service_impl.cc(1089)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[93185:0129/154905.519661:ERROR:gpu_process_host.cc(991)] GPU process exited unexpectedly: exit_code=8704
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '23.3.3')
failed to bind extensions
15:49:06.780 › :electron.handler/watch-dir {:path "/home/user/.logseq/config"}
15:49:06.804 › :electron.handler/unwatch-dir {:path "/home/user/path/to/LogSeq/work"}
15:49:06.805 › :electron.handler/watch-dir {:path "/home/user/path/to/LogSeq/work"}
```
