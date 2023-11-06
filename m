From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: init at 0.4.0
Date: Mon, 06 Nov 2023 00:40:20 +0000
Message-ID: <263320.c1793908638@nixpkgs.nixlore.dev>
In-Reply-To: <263320@nixpkgs.nixlore.dev>
References: <263320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263320#issuecomment-1793908638
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Platforms are already in list form:
> 
> ```nix
> platforms = with platforms; [ all ];
> badPlatforms = with platforms; [ darwin ];
> ```
> 
> ->
> 
> ```nix
> platforms = platforms.all;
> badPlatforms = platforms.darwin;
> ```

Thanks! 😅
