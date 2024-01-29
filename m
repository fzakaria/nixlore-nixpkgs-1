From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Mon, 29 Jan 2024 10:52:48 +0000
Message-ID: <283610.c1914440272@nixpkgs.nixlore.dev>
In-Reply-To: <283610@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#issuecomment-1914440272
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux, aarch64-linux and aarch64-darwin (last one provided by author)
- [x] executables tested on x86_64-linux, aarch64-linux
- [x] `meta.description` is set and fits guidelines **requested changes**
- [x] `meta.license` fits upstream license **(partially)**
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed **no patches**
- [x] patches that are remotely available are fetched rather than vendored **no patches**

##### Possible improvements

##### Comments

`pname` and ` mainProgram = "CarCareTracker";` differs a lot. That difference may be confusing for end user. (optional, opinion)

Except that everything looks good to me, but you'll need to wait for a more experienced reviewer. Please update your **Things done** checklist
