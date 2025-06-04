From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-ai: init at v0.0.9
Date: Wed, 04 Jun 2025 12:49:23 +0000
Message-ID: <408030.rc2126520260@nixpkgs.nixlore.dev>
In-Reply-To: <408030.rc2094156621@nixpkgs.nixlore.dev>
References: <408030@nixpkgs.nixlore.dev> <408030.rc2094156621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408030#discussion_r2126520260
X-GitHub-Login: JohnRTitor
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

@pilz0 that is a highly unprofessional response with an emoji and then proceeding to resolve the conversation with no discussion whatsover.

I kind of agree with @LordGrimmauld's take here, but I feel like someone who will use it on purpose would know this already (about the security implications).

We traditionally use knownVulnerabilities for CVEs and such, so I am not sure if we should apply this suggestion.
