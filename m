From: "youhaveme9" <youhaveme9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.devgoldyutils, python312Packages.devgoldyutils: init at 3.0.0
Date: Mon, 20 May 2024 10:00:25 +0000
Message-ID: <312461.c2120109556@nixpkgs.nixlore.dev>
In-Reply-To: <312461@nixpkgs.nixlore.dev>
References: <312461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312461#issuecomment-2120109556
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM
> 
> The commits are still off, though.
> 
> You should have exactly two commits:
> 
> ```
> maintainers: add roshaen
> python311Packages.devgoldyutils, python312Packages.devgoldyutils: init at 3.0.0
> ```
> 
> The maintainer commit should come first, as the package needs to reference that entry.

Commit messages fixed
Avoided using with lib at block level
