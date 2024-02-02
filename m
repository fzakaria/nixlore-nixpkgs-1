From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Xorg visually freezing in VMware VM
Date: Fri, 02 Feb 2024 19:28:32 +0000
Message-ID: <280159.c1924545277@nixpkgs.nixlore.dev>
In-Reply-To: <280159@nixpkgs.nixlore.dev>
References: <280159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280159#issuecomment-1924545277
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting the following in my vmx file seems to workaround the issue:
> 
> ```
> mks.enableDX12Renderer = "FALSE"
> mks.enableGLRenderer = "TRUE"
> ```

By keeping 3D Acceleratiion?
