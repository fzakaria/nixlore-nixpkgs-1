From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: rename required AUTOFS4_FS to AUTOFS_FS
Date: Fri, 20 Oct 2023 06:42:21 +0000
Message-ID: <262167.c1772173591@nixpkgs.nixlore.dev>
In-Reply-To: <262167@nixpkgs.nixlore.dev>
References: <262167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262167#issuecomment-1772173591
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error:
>        Failed assertions:
>        - CONFIG_AUTOFS4_FS is not enabled!

I also found this problem when compiling the development board kernel, and the configuration generated on the 6.5 kernel reported this error. I had to manually add the `CONFIG_AUTOFS4_FS` to the generated configuration.
