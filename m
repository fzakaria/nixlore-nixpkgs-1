From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.llama-cpp-python: init at 0.3.1
Date: Fri, 25 Oct 2024 19:52:11 +0000
Message-ID: <349657.c2438680800@nixpkgs.nixlore.dev>
In-Reply-To: <349657@nixpkgs.nixlore.dev>
References: <349657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349657#issuecomment-2438680800
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @alexvorobiev CUDA support builds without any overrides, do you change default cuda in your overlays ?
> 
> I have to use CUDA 12.2 for now, could that be the issue?

yes, it seems to only build with 12.4  ( which is default in nixpkgs )
