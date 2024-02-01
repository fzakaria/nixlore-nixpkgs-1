From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grails: 6.1.0 -> 6.1.2
Date: Thu, 01 Feb 2024 14:56:06 +0000
Message-ID: <274474.c1921522337@nixpkgs.nixlore.dev>
In-Reply-To: <274474@nixpkgs.nixlore.dev>
References: <274474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274474#issuecomment-1921522337
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ /nix/store/s1wip2kk9mfidk8cgkz28ypgf793hzv8-grails-6.1.1/bin/grails
> 
> ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
> 
> Please set the JAVA_HOME variable in your environment to match the
> location of your Java installation.
> ```

It's been that way (require java in PATH at runtime) since 2015, apparently (238f4d16525b3cbbdcb5104af0c999725b043a7d). I don't know if we should change it, but at least it's not a regression in this PR.
