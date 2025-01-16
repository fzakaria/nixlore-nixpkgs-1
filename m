From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: january 2025 releases
Date: Thu, 16 Jan 2025 18:45:24 +0000
Message-ID: <374284.rc1919031193@nixpkgs.nixlore.dev>
In-Reply-To: <374284.rc1918456218@nixpkgs.nixlore.dev>
References: <374284@nixpkgs.nixlore.dev> <374284.rc1918456218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374284#discussion_r1919031193
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -77,7 +78,9 @@ async def run_update_script(nixpkgs_root: str, merge_lock: asyncio.Lock, temp_di
>          eprint(f"--- SHOWING ERROR LOG FOR {package['name']} ----------------------")
>          eprint()
>          eprint(e.stderr.decode('utf-8'))
> -        with open(f"{package['pname']}.log", 'wb') as logfile:
> +        with open(f"{package['pname']}.out.log", 'wb') as logfile:

I dropped this change because there's no sense rushing it or holding up this PR.  It would still be nice to get some feedback on dealing with update scripts that write to both stdout and stderr.
