From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Thu, 23 Jan 2025 04:44:12 +0000
Message-ID: <375910.c2608845002@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2608845002
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![Image](https://github.com/user-attachments/assets/476012d3-57a5-47db-b62f-aece34f20249)
> 
> https://rocm.docs.amd.com/projects/install-on-linux/en/latest/reference/system-requirements.html
> 
> 6900XT isn't currently supported
> 
> Refer to [ROCm/ROCm#4276](https://github.com/ROCm/ROCm/discussions/4276)

Wym? Rocm works great for me in Blender. Also Ollama lists support for my GPU.

I'll try the `rocmOverrideGfx = "10.3.0";` today, thank you very much everyone!
