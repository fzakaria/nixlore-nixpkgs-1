From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Wed, 18 Oct 2023 02:31:13 +0000
Message-ID: <261704.rc1363035280@nixpkgs.nixlore.dev>
In-Reply-To: <261704.r1683800761@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.r1683800761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1363035280
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dublin-traceroute/default.nix b/pkgs/tools/networking/dublin-traceroute/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "dublin-traceroute";
> +  version = "unstable-2023-04-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "insomniacslk";
> +    repo = "dublin-traceroute";
> +    rev = "2fb78ea05596dfdf8f7764b497eb8d3a812cb695";
> +    sha256 = "sha256-E1HYMd0wDTfAZ0TamQFazh8CPhMa2lNIbF4aEBf5qhk=";

```suggestion
    hash = "sha256-E1HYMd0wDTfAZ0TamQFazh8CPhMa2lNIbF4aEBf5qhk=";
```
