From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: include /lib/firmware/edid
Date: Tue, 02 Apr 2024 12:52:04 +0000
Message-ID: <299300.c2031963605@nixpkgs.nixlore.dev>
In-Reply-To: <299300@nixpkgs.nixlore.dev>
References: <299300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299300#issuecomment-2031963605
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pull request has been mentioned on **NixOS Discourse**. There might be relevant details there:
> 
> [discourse.nixos.org/t/copying-custom-edid/31593/26](https://discourse.nixos.org/t/copying-custom-edid/31593/26)

potential candidates:
- 2024-02-24 https://github.com/torvalds/linux/commit/21db6199f201fab18d225cce7d94b5fcbc459bf6
- 2024-02-26 https://github.com/torvalds/linux/commit/89ac522d4507126d353834973ddbbf7b6acfdeef - this one significantly modifed EDID loading
