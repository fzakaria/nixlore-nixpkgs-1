From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.1.2 -> 3.1.4
Date: Tue, 24 Sep 2024 13:53:53 +0000
Message-ID: <344149.c2371347718@nixpkgs.nixlore.dev>
In-Reply-To: <344149@nixpkgs.nixlore.dev>
References: <344149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344149#issuecomment-2371347718
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have prepared https://github.com/Scrumplex/traefik/commit/21f0062a6d570f12ce51646cacdcb28178d8be6f which is https://github.com/traefik/traefik/commit/584144100524277829f26219baaab29a53b8134f but merged into v3.1.2 (the last version before upstream updated to Go 1.23)

What I had to merge:
```
Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   pkg/middlewares/auth/forward.go
	both modified:   pkg/middlewares/forwardedheaders/forwarded_header.go
	both modified:   pkg/middlewares/headers/headers.go
```
Edit: I corrected the patch just now. I didn't merge one line properly (variable declaration instead of assignment in headers.go)
