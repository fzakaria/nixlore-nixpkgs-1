From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Fri, 31 May 2024 20:45:37 +0000
Message-ID: <316248.rc1622935616@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1622935616
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = "Full-stack of open-webui. open-webui is a user-friendly WebUI for LLMs (Formerly Ollama WebUI)";
> +    homepage = "https://github.com/open-webui/open-webui";
> +    changelog = "https://github.com/open-webui/open-webui/blob/${tusc.version}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ shivaraj-bh ];
> +    mainProgram = pname;

Use explicit string literal.
