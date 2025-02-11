From: "h7lv2" <h7lv2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virglrenderer: Expose Venus and AMDGPU native context support as options
Date: Tue, 11 Feb 2025 19:57:06 +0000
Message-ID: <379454.c2651931641@nixpkgs.nixlore.dev>
In-Reply-To: <379454@nixpkgs.nixlore.dev>
References: <379454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379454#issuecomment-2651931641
X-GitHub-Login: h7lv2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding onto this, with QEMU 9.2.0, Linux 6.13 and Mesa 24.2 all being present in unstable, all of the stack supports Venus, except for virglrenderer. This results in a silent error when `virtio-vga-gl` is used with QEMU, with the only notification to the user being the terminal output:

```
Render server support was not enabled in virglrenderer
qemu: virgl could not be initialized: -1
```

Would be rather nice to have virglrenderer rebuilt to accommodate the new feature.
