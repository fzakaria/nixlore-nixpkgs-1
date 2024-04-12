From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix various metadata urls
Date: Fri, 12 Apr 2024 22:04:01 +0000
Message-ID: <299293.rc1563266797@nixpkgs.nixlore.dev>
In-Reply-To: <299293.patch.915b968b3369@nixpkgs.nixlore.dev>
References: <299293@nixpkgs.nixlore.dev> <299293.patch.915b968b3369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299293#discussion_r1563266797
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ec2stepshell/default.nix b/pkgs/tools/security/ec2stepshell/default.nix
> @@ -40,7 +43,7 @@ python3.pkgs.buildPythonApplication rec {
>      description = "AWS post-exploitation tool";
>      mainProgram = "ec2stepshell";
>      homepage = "https://github.com/saw-your-packet/EC2StepShell";
> -    changelog = "https://github.com/saw-your-packet/EC2StepShell/blob/${version}/CHANGELOG.txt";
> +    changelog = "https://github.com/saw-your-packet/EC2StepShell/blob/${rev}/CHANGELOG.txt";

if you put `src.rev` here instead of referring to the constant, you don't need to define the constant containing the git commit hash.
