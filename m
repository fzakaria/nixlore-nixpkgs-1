From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima fault when using docker template with go < 1.23.0
Date: Thu, 12 Jun 2025 06:11:29 +0000
Message-ID: <339296.c2965243705@nixpkgs.nixlore.dev>
In-Reply-To: <339296@nixpkgs.nixlore.dev>
References: <339296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339296#issuecomment-2965243705
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried the command with draft v1.1.1 https://github.com/NixOS/nixpkgs/pull/415093 on nixos-25.05, it seems working.

```console
> limactl --version
limactl version 1.1.1

> limactl create --name nixpkgs-339296 template://docker
? Creating an instance "nixpkgs-339296" Proceed with the current configuration
INFO[0003] Attempting to download the image              arch=x86_64 digest="sha256:8d6161defd323d24d66f85dda40e64e2b9021aefa4ca879dcbc4ec775ad1bbc5" location="https://cloud-images.ubuntu.com/releases/noble/release-20250516/ubuntu-24.04-server-cloudimg-amd64.img"
INFO[0004] Using cache "/home/kachick/.cache/lima/download/by-url-sha256/1fd71ea0c23d063af1143a67202ebe07aa7f44e6a71a6a37ca115ab538ab6edd/data"
INFO[0004] Run `limactl start nixpkgs-339296` to start the instance.
```

I think it also works on current v1.0.7. Please try it with newer versions.
