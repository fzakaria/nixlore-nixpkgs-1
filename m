From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dotnet: october 2024 releases
Date: Sun, 13 Oct 2024 17:59:01 +0000
Message-ID: <348077.rc1798472075@nixpkgs.nixlore.dev>
In-Reply-To: <348077.patch.e81b7d4f57ea@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev> <348077.patch.e81b7d4f57ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077#discussion_r1798472075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -12,6 +12,7 @@
>  
>  class CalledProcessError(Exception):
>      process: asyncio.subprocess.Process
> +    stderr: bytes

This should be Optional as in https://github.com/NixOS/nixpkgs/pull/194908
