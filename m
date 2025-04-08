From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reddit-tui: init at 0.3.4
Date: Tue, 08 Apr 2025 17:20:32 +0000
Message-ID: <397162.rc2033696554@nixpkgs.nixlore.dev>
In-Reply-To: <397162.patch.28b8f26febb8@nixpkgs.nixlore.dev>
References: <397162@nixpkgs.nixlore.dev> <397162.patch.28b8f26febb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397162#discussion_r2033696554
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reddit-tui/package.nix b/pkgs/by-name/re/reddit-tui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    changelog = "https://github.com/tonymajestro/reddit-tui/releases/tag/v${version}";
> +    homepage = "https://github.com/tonymajestro/reddit-tui";
> +    description = "Terminal UI for reddit";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.LazilyStableProton ];
> +    mainProgram = "reddittui";
> +  };
> +}

```suggestion
})
```
