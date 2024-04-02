From: "zeroware" <zeroware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virglrenderer with video hardware decoding
Date: Tue, 02 Apr 2024 08:22:11 +0000
Message-ID: <300897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300897
X-GitHub-Login: zeroware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###  virglrenderer : add support for hardware video acceleration 

Hello,
virglrenderer supports hardware video decoding for H.264 and H.265 since 1.0.0.

You can find the relevant option to enable here : https://gitlab.freedesktop.org/virgl/virglrenderer/-/blob/virglrenderer-1.0.1/meson.build?ref_type=tags#L325

Would be cool to enable the option or maybe under a flag ?

I'd love to help but I don't know much about building with `meson`. If you have some guideline on how to do it I can do some testing.

### Expected behavior

Hardware video decoding in guest when using virgl graphics in qemu.


### Notify maintainers

@xeji and maybe @trofi ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300897
