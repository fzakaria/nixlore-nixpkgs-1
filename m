From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flottbot: init at 0.13.0
Date: Tue, 20 Feb 2024 19:07:52 +0000
Message-ID: <290084.rc1496356007@nixpkgs.nixlore.dev>
In-Reply-To: <290084.rc1495345592@nixpkgs.nixlore.dev>
References: <290084@nixpkgs.nixlore.dev> <290084.rc1495345592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290084#discussion_r1496356007
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flottbot/version.patch b/pkgs/by-name/fl/flottbot/version.patch
> @@ -0,0 +1,37 @@
> [...]
> + 	"fmt"
> +-	"runtime/debug"
> +-
> +-	"github.com/Masterminds/semver/v3"
> + )
> + 
> + // Version supplies the semantic version.
> +@@ -14,20 +11,8 @@ var Version string

I don't have strong opinion, I am just offering options.

patch is more correct, ldflags is less code :-)
