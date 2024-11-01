From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Fri, 01 Nov 2024 02:50:56 +0000
Message-ID: <352579.rc1825372137@nixpkgs.nixlore.dev>
In-Reply-To: <352579@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#discussion_r1825372137
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmark/0001-fix-build.patch b/pkgs/by-name/al/allmark/0001-fix-build.patch
> @@ -0,0 +1,92 @@
> [...]
> +--- a/web/orchestrator/search/fulltextindex.go
> ++++ b/web/orchestrator/search/fulltextindex.go
> +@@ -8,7 +8,7 @@ import (
> + 	"github.com/andreaskoch/allmark/common/logger"
> + 	"github.com/andreaskoch/allmark/common/route"
> + 	"github.com/andreaskoch/allmark/model"
> +-	"github.com/andreaskoch/fulltext"
> ++	"github.com/andreaskoch/allmark/common/fulltext"

This is weird. Do you want to selectively adopt an updated commit or apply patch to it? The former can be done within go.mod, see https://stackoverflow.com/questions/53682247/how-to-point-go-module-dependency-in-go-mod-to-a-latest-commit-in-a-repo
