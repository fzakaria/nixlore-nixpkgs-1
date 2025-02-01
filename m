From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Update logreader warning description
Date: Sat, 01 Feb 2025 22:14:51 +0000
Message-ID: <372187.rc1938355491@nixpkgs.nixlore.dev>
In-Reply-To: <372187.rc1938352854@nixpkgs.nixlore.dev>
References: <372187@nixpkgs.nixlore.dev> <372187.rc1938352854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372187#discussion_r1938355491
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
> @@ -245,18 +245,18 @@ that are managed by Nix. If you want automatic updates it is recommended that yo
> [...]
>  
>  This is because
>  
>  * our module writes logs into the journal (`journalctl -t Nextcloud`)
>  * the Logreader application that allows reading logs in the admin panel is enabled
>    by default and requires logs written to a file.
>  
> -The logreader application doesn't work, as it was the case before. The only change is that

I'm not sure what you mean? I removed the sentence, so yes it doesn't fit anymore.
