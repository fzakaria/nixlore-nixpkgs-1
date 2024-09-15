From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.avante-nvim: init at 2024-09-14
Date: Sun, 15 Sep 2024 20:23:22 +0000
Message-ID: <341927.c2351780423@nixpkgs.nixlore.dev>
In-Reply-To: <341927@nixpkgs.nixlore.dev>
References: <341927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341927#issuecomment-2351780423
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The require check is failing:
> 
> ```
> Check whether the following module can be imported: avante
> ...
> ```

This was a bug in the check hook, fixed in https://github.com/NixOS/nixpkgs/pull/339921
