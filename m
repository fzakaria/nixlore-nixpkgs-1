From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.leetcode-nvim: init at 2024-06-27
Date: Mon, 23 Sep 2024 18:20:18 +0000
Message-ID: <340378.c2369038235@nixpkgs.nixlore.dev>
In-Reply-To: <340378@nixpkgs.nixlore.dev>
References: <340378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340378#issuecomment-2369038235
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> ha indeed. The neovimRequireCheckHook just adds the listed dependencies to RTP. a quickfix could be to add `vimUtils.transitiveClosure dependencies` to rtp instead. It still wont work for plugins that pull python provider/extra programs dependencies etc but could work for 90% plugins. Ideally we would use the same utilities to generate the wrapped neovim and the tests. We are getting there :)

https://github.com/NixOS/nixpkgs/pull/342240 fixes it, no?
