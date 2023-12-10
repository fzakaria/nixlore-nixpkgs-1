From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivy: add shell completions
Date: Sun, 10 Dec 2023 01:54:10 +0000
Message-ID: <268059.rc1421670359@nixpkgs.nixlore.dev>
In-Reply-To: <268059.patch.5db0106ca317@nixpkgs.nixlore.dev>
References: <268059@nixpkgs.nixlore.dev> <268059.patch.5db0106ca317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268059#discussion_r1421670359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
> @@ -51,6 +67,7 @@ buildGoModule rec {
>        vulnerabilities of OS packages (Alpine, RHEL, CentOS, etc.) and
>        application dependencies (Bundler, Composer, npm, yarn, etc.).
>      '';
> +    mainProgram = pname;

```suggestion
    mainProgram = "trivy";
```
The purpose of this fields is to no inherit pname
