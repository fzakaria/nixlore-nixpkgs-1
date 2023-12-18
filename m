From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syn2mas: init at 0.7.0
Date: Mon, 18 Dec 2023 14:50:45 +0000
Message-ID: <275058.rc1430242098@nixpkgs.nixlore.dev>
In-Reply-To: <275058.patch.51f5b7df9723@nixpkgs.nixlore.dev>
References: <275058@nixpkgs.nixlore.dev> <275058.patch.51f5b7df9723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275058#discussion_r1430242098
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syn2mas/package.nix b/pkgs/by-name/sy/syn2mas/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  meta = with lib; {
> +    description = "Tool to help with the migration of a Matrix Synapse installation to the Matrix Authentication Service.";
> +    homepage = "https://github.com/matrix-org/matrix-authentication-service/tree/main/tools/syn2mas";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ teutat3s ];

Please set `meta.mainProgram`.
