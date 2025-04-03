From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] joplin-desktop: add multiarch update script
Date: Thu, 03 Apr 2025 15:08:42 +0000
Message-ID: <375286.rc2027219843@nixpkgs.nixlore.dev>
In-Reply-To: <375286.patch.c252ce32740d@nixpkgs.nixlore.dev>
References: <375286@nixpkgs.nixlore.dev> <375286.patch.c252ce32740d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375286#discussion_r2027219843
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/release-data.json b/pkgs/by-name/jo/joplin-desktop/release-data.json
> @@ -0,0 +1,15 @@
> [...]
> +    "url": "https://github.com/laurent22/joplin/releases/download/v3.2.12/Joplin-3.2.12.dmg",
> +    "sha256": "1d292zc83dl63hijdfi6vkxbwdyzqwbxhdfmpkxiz32382ysy5gk"
> +  },
> +  "aarch64-darwin": {
> +    "url": "https://github.com/laurent22/joplin/releases/download/v3.2.12/Joplin-3.2.12-arm64.dmg",
> +    "sha256": "0c2ab9yai3iqwrvpz1z3c51bdcl06njj4nrnjdmxbv5aj9pfm740"
> +  }
> +}

```suggestion
{
  "version": "3.2.13",
  "x86_64-linux": {
    "url": "https://github.com/laurent22/joplin/releases/download/v3.2.13/Joplin-3.2.13.AppImage",
    "sha256": "06xmm2annf3i8qfi8hclac3lgfssb2f3sx06vgabgsn67i8gid20"
  },
  "x86_64-darwin": {
    "url": "https://github.com/laurent22/joplin/releases/download/v3.2.13/Joplin-3.2.13.dmg",
    "sha256": "1z9lp07z85jf1g2rwzn4q5kssfqqb921lfqgkjkjnz12padf3kpf"
  },
  "aarch64-darwin": {
    "url": "https://github.com/laurent22/joplin/releases/download/v3.2.13/Joplin-3.2.13-arm64.dmg",
    "sha256": "0r7rfka60vrynwxdfk71mbhdwxv2rivxqc2qpzrhmz26h8vksm3h"
  }
}
```
