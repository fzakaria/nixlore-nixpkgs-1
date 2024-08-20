From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Tue, 20 Aug 2024 16:10:15 +0000
Message-ID: <336069.c2299228973@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2299228973
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the workaround doesn't work for me:

```
❯ wezterm
wp_linux_drm_syncobj_surface_v1#65: error 4: explicit sync is used, but no acquire point is set
17:09:59.440  ERROR  wezterm_gui > running message loop: error during event_q.dispatch protocol_error=Some(ProtocolError { code: 4, object_id: 65, object_interface: "wp_linux_drm_syncobj_surface_v1", message: "" }): Protocol error (os error 71); terminating
warning: queue 0x55f988a471c0 destroyed while proxies still attached:
```
