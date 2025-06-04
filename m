From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-ai: init at v0.0.9
Date: Wed, 04 Jun 2025 12:56:36 +0000
Message-ID: <408030.rc2126535076@nixpkgs.nixlore.dev>
In-Reply-To: <408030.rc2094156621@nixpkgs.nixlore.dev>
References: <408030@nixpkgs.nixlore.dev> <408030.rc2094156621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408030#discussion_r2126535076
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-ai/package.nix b/pkgs/by-name/ku/kubectl-ai/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "AI powered Kubernetes Assistant";
> +    homepage = "https://github.com/GoogleCloudPlatform/kubectl-ai";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ pilz ];
> +    mainProgram = "kubectl-ai";

(cross-posted from matrix)
i know pilz, she is an entity frequenting my local hackerspace - We had a chat about it, and while my review was maybe more polemic than it needed to be, i don't particularly like making the problem of "copy command and execute" any worse by making the commands come from a basically unreviewed source. The tool itself asks for confirmation before each command that is being run. It is not completely unsupervised - if it were, i'd have insisted on that knownVuln note.
