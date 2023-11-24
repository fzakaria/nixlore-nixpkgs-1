From: "MrScriptX" <MrScriptX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel panic on kernel 6.1.63 NixOS version 23.05
Date: Fri, 24 Nov 2023 11:51:58 +0000
Message-ID: <269603.c1825564982@nixpkgs.nixlore.dev>
In-Reply-To: <269603@nixpkgs.nixlore.dev>
References: <269603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269603#issuecomment-1825564982
X-GitHub-Login: MrScriptX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a photo of the traceback.

![IMG_20231124_124711](https://github.com/NixOS/nixpkgs/assets/20596119/f8f6b406-6a7a-4fc9-af62-9a6f7b8e0e78)

Additional info : when upgrading to 6.6.2, su and sudo are broken. they won't prompt for password and just fail. When looking into it, the issue can be found regardless of the kernel version when running nixos-rebuild where we can see a `su: Authentification failure` being log.
