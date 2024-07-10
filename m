From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky-notes: init at 0.2.5
Date: Wed, 10 Jul 2024 10:14:11 +0000
Message-ID: <324949.c2220099607@nixpkgs.nixlore.dev>
In-Reply-To: <324949@nixpkgs.nixlore.dev>
References: <324949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324949#issuecomment-2220099607
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You may notice that `about` dialog will falsely report its version as `0.2.1`. This is expected. The source code is actually based upon [v0.2.5](https://github.com/vixalien/sticky/releases/tag/v0.2.5) tag.
> 
> You need this:
> 
> https://github.com/NixOS/nixpkgs/blob/655a58a72a6601292512670343087c2d75d859c1/pkgs/applications/editors/marker/default.nix#L44-L46

Thanks! Now included in latest commit :)
