From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] har-to-k6: init at 0.14.10
Date: Tue, 21 Jan 2025 10:54:19 +0000
Message-ID: <374901.rc1923504809@nixpkgs.nixlore.dev>
In-Reply-To: <374901.patch.fb944e3cb758@nixpkgs.nixlore.dev>
References: <374901@nixpkgs.nixlore.dev> <374901.patch.fb944e3cb758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374901#discussion_r1923504809
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/har-to-k6/package.nix b/pkgs/by-name/ha/har-to-k6/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  npmDepsHash = "sha256-PCLCDmuFFd2lcIpFoeYNvL3DVo55GoLcLP6SnAu67NM=";
> +
> +  meta = {
> +    description = "Converts LI-HAR and HAR to K6 script";
> +    homepage = "https://github.com/grafana/har-to-k6";

```suggestion
    homepage = "https://github.com/grafana/har-to-k6";
    changelog = "https://github.com/grafana/har-to-k6/releases/tag/v${version}";
```
