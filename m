From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] coreutils: apply patch for CVE-2024-0684
Date: Sat, 30 Mar 2024 20:19:42 +0000
Message-ID: <300310.rc1545491503@nixpkgs.nixlore.dev>
In-Reply-To: <300310.patch.bbd6f0097b36@nixpkgs.nixlore.dev>
References: <300310@nixpkgs.nixlore.dev> <300310.patch.bbd6f0097b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300310#discussion_r1545491503
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-rbz8/omSNbceh2jc8HzVMlILf1T5qAZIQ/jRmakEu6o=";
>    };
>  
> +  patches = [
> +    ./CVE-2024-0684.patch

```suggestion
    # https://www.openwall.com/lists/oss-security/2024/01/18/2
    ./CVE-2024-0684.patch
```

Rationale: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md
