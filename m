From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Thu, 23 Jan 2025 22:35:17 +0000
Message-ID: <372249.c2611155506@nixpkgs.nixlore.dev>
In-Reply-To: <372249@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#issuecomment-2611155506
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails:
```console
readest>     Running beforeBuildCommand `pnpm build`
readest>  ERR_PNPM_RECURSIVE_EXEC_FIRST_FAIL  Command "build" not found
readest>     Error beforeBuildCommand `pnpm build` failed with exit code 254
```
