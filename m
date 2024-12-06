From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware video driver crashes loading GLX if 3D acceleration is on after upgrading to 24.11
Date: Fri, 06 Dec 2024 21:04:43 +0000
Message-ID: <362294.c2524173145@nixpkgs.nixlore.dev>
In-Reply-To: <362294@nixpkgs.nixlore.dev>
References: <362294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362294#issuecomment-2524173145
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VMWare support told me to add the following to my VM's vmx file which fixed a number of graphical issues:

```ini
mks.enableDX12Renderer = "FALSE"
mks.enableGLRenderer = "TRUE"
```

I'm not sure if that will fix the crash or not but it's worth a shot.
