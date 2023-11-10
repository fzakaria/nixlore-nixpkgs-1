From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-judge: init at 1.8.0
Date: Fri, 10 Nov 2023 19:10:50 +0000
Message-ID: <266576.rc1389794959@nixpkgs.nixlore.dev>
In-Reply-To: <266576@nixpkgs.nixlore.dev>
References: <266576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266576#discussion_r1389794959
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/go-judge/default.nix b/pkgs/servers/go-judge/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "criyle";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-iKSOD/jh7NgGUNeQxFqlZDcctUXBDC1Tjxsm0Q2iZ3I=";
> +  };
> +
> +  vendorSha256 = "sha256-GVsRflqqt+PwVGWaNGMH4prKQ5pWqPRlsTBJZtC+7zo=";

```suggestion
  vendorHash = "sha256-GVsRflqqt+PwVGWaNGMH4prKQ5pWqPRlsTBJZtC+7zo=";
```
