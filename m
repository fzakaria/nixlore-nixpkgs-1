From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flottbot: init at 0.13.0
Date: Tue, 20 Feb 2024 10:57:33 +0000
Message-ID: <290084.rc1495623775@nixpkgs.nixlore.dev>
In-Reply-To: <290084.rc1495345592@nixpkgs.nixlore.dev>
References: <290084@nixpkgs.nixlore.dev> <290084.rc1495345592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290084#discussion_r1495623775
X-GitHub-Login: bryanhonof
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

That works for the version, yes. But it doesn't work for the git hash. Since it uses the debug module. 

I tried being consistent in the method applied to get these versions in there. But, I have no strong opinion on how we get it there.

Would you rather see the ldFlags approach for the version, and the patch for the git hash?
