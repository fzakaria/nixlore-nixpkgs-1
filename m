From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop window is blank
Date: Fri, 08 Dec 2023 22:06:15 +0000
Message-ID: <272843.c1847901489@nixpkgs.nixlore.dev>
In-Reply-To: <272843@nixpkgs.nixlore.dev>
References: <272843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272843#issuecomment-1847901489
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be `rm -rf ~/.config/Element/GPUCache`, as in https://github.com/NixOS/nixpkgs/issues/244486#issuecomment-1643916313
