From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnxruntime: mark as broken on aarch64-linux
Date: Fri, 13 Jun 2025 23:55:54 +0000
Message-ID: <416434.c2971990748@nixpkgs.nixlore.dev>
In-Reply-To: <416434@nixpkgs.nixlore.dev>
References: <416434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416434#issuecomment-2971990748
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can't seem to reproduce the failure importing onnxruntime manually.
> 
> Can you try building #416102 on ARM please?

I can reproduce the issue building vectorcode, but not with importing onnxruntime manually, or building vectorcode with sandbox disabled.
