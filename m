From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Direnv support
Date: Thu, 27 Jun 2024 07:40:34 +0000
Message-ID: <322650.rc1656627101@nixpkgs.nixlore.dev>
In-Reply-To: <322650.patch.f0160baa7af8@nixpkgs.nixlore.dev>
References: <322650@nixpkgs.nixlore.dev> <322650.patch.f0160baa7af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322650#discussion_r1656627101
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.envrc b/.envrc
> @@ -0,0 +1 @@
> +use nix

```suggestion
use nix
watch_file .envrc.private
if [[ -f .envrc.private ]]; then
  source_env .envrc.private
fi
```
