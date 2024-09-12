From: "jatcwang" <jatcwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Thu, 12 Sep 2024 19:10:25 +0000
Message-ID: <337451.rc1757428756@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1743702845@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1743702845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1757428756
X-GitHub-Login: jatcwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/instant-scala/default.nix b/pkgs/development/tools/misc/instant-scala/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jatcwang";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "jqSvKTL8NzqjwqDj/+55YWecx2bnzuArP8RdfH5q/1U=";
> +  };
> +  
> +  propagateBuildInputs = [

The idea is that any downsteram packages (if any) that uses instant-scala will require bash & scala-cli to run anyway.

(If I'm understanding it right.. Basing my interpretation off https://gist.github.com/CMCDragonkai/45359ee894bc0c7f90d562c4841117b5)
