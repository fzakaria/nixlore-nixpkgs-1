From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sat, 13 Jan 2024 21:18:54 +0000
Message-ID: <276050.rc1451607938@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1451587814@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1451587814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451607938
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/update.py b/pkgs/development/compilers/flutter/update.py
> @@ -0,0 +1,386 @@
> [...]
> +    process.wait()
> +    temp.close()
> +    return stderr
> +
> +
> +def get_artifact_hashes(flutter_compact_version):
> +    code = """
> +        {

updated. what do you think?
