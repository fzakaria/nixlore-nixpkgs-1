From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paup: Rename paup to paup-cli
Date: Thu, 31 Oct 2024 18:22:32 +0000
Message-ID: <341265.rc1824988838@nixpkgs.nixlore.dev>
In-Reply-To: <341265.patch.1fcd82e7c8eb@nixpkgs.nixlore.dev>
References: <341265@nixpkgs.nixlore.dev> <341265.patch.1fcd82e7c8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341265#discussion_r1824988838
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1175,6 +1175,7 @@ mapAliases ({
>    partition-manager = libsForQt5.partitionmanager; # Added 2024-01-08
>    pash = throw "'pash' has been removed: abandoned by upstream. Use 'powershell' instead"; # Added 2023-09-16
>    patchelfStable = patchelf; # Added 2024-01-25
> +  paup = lib.warn "'paup' has been renamed to 'paup-cli'" paup-cli; # Added 2024-09-11

This should just be a direct alias and eventually a throw after an undetermined amount of time

```suggestion
  paup = paup-cli; # Added 2024-09-11
```
