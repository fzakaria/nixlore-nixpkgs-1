From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq 0.10.3 does not launch
Date: Sat, 20 Jan 2024 23:53:03 +0000
Message-ID: <281531.c1902436159@nixpkgs.nixlore.dev>
In-Reply-To: <281531@nixpkgs.nixlore.dev>
References: <281531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281531#issuecomment-1902436159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a new version in master. 

Well it still doesn't launch but at least this resulted in some output

```(rsapi) init loggers
00:48:42.630 › Logseq App(0.10.5) Starting... 
00:48:42.644 › restore proxy settings {:type "system"}
00:48:42.645 › set proxy to {:type "system"}
[126117:0121/004842.771191:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[126117:0121/004842.771886:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[126117:0121/004842.772102:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[126117:0121/004842.772174:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[126117:0121/004842.772251:ERROR:shared_image_factory.cc(926)] CreateSharedImage: could not create backing.
[126117:0121/004842.772337:ERROR:shared_image_factory.cc(758)] DestroySharedImage: Could not find shared image mailbox
[126117:0121/004842.772605:ERROR:gpu_service_impl.cc(1089)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[126054:0121/004842.785005:ERROR:gpu_process_host.cc(991)] GPU process exited unexpectedly: exit_code=8704
[126169:0121/004842.879258:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[126169:0121/004842.879379:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[126169:0121/004842.879573:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[126169:0121/004842.879656:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[126169:0121/004842.879727:ERROR:shared_image_factory.cc(926)] CreateSharedImage: could not create backing.
[126169:0121/004842.879795:ERROR:shared_image_factory.cc(758)] DestroySharedImage: Could not find shared image mailbox
[126169:0121/004842.879886:ERROR:gpu_service_impl.cc(1089)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[126054:0121/004842.894351:ERROR:command_buffer_proxy_impl.cc(319)] GPU state invalid after WaitForGetOffsetInRange.
[126054:0121/004842.895294:ERROR:gpu_process_host.cc(991)] GPU process exited unexpectedly: exit_code=8704
[126179:0121/004843.000361:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[126179:0121/004843.000522:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=SCANOUT
[126179:0121/004843.000705:ERROR:gbm_wrapper.cc(253)] Failed to export buffer to dma_buf: No such file or directory (2)
[126179:0121/004843.000759:ERROR:gbm_pixmap_wayland.cc(82)] Cannot create bo with format= RGBA_8888 and usage=GPU_READ
[126179:0121/004843.000828:ERROR:shared_image_factory.cc(926)] CreateSharedImage: could not create backing.
[126179:0121/004843.000920:ERROR:shared_image_factory.cc(758)] DestroySharedImage: Could not find shared image mailbox
[126179:0121/004843.001038:ERROR:gpu_service_impl.cc(1089)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[126054:0121/004843.011736:ERROR:gpu_process_host.cc(991)] GPU process exited unexpectedly: exit_code=8704
```


> Please also test the official AppImage

The AppImage launches and seem to work fine.
