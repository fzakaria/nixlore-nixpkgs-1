From: "dearrrfish" <dearrrfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Fri, 17 May 2024 05:48:54 +0000
Message-ID: <302059.c2116742534@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2116742534
X-GitHub-Login: dearrrfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have same issue since recently update, and I need to put both below in kernelparams to remove unknown display.
```
nvidia-drm.modset=1
initcall_blacklist=simpledrm_platform_driver_init
```

Also, same two line of panic messages after grub as above.
