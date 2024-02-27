From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Chainsaw
Date: Tue, 27 Feb 2024 21:08:55 +0000
Message-ID: <291892.rc1504993348@nixpkgs.nixlore.dev>
In-Reply-To: <291892.patch.461059627ae2@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev> <291892.patch.461059627ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892#discussion_r1504993348
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description = "Chainsaw is a tool developed to run end to end tests in Kubernetes clusters.";
> +    homepage = "https://github.com/kyverno/chainsaw";
> +    changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    mainProgram = "chainsaw";
> +    maintainers = with maintainers; [ Sanskarzz ];
> +  };
> +}

To match the opening parenthesis above before `finalAttrs`
```suggestion
})
```
