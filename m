From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] updatecli: init at 0.70.0
Date: Mon, 08 Jan 2024 17:24:03 +0000
Message-ID: <279640.rc1445043116@nixpkgs.nixlore.dev>
In-Reply-To: <279640@nixpkgs.nixlore.dev>
References: <279640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279640#discussion_r1445043116
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/updatecli/default.nix b/pkgs/development/tools/updatecli/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "updatecli";
> +  version = "0.70.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "updatecli";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-MQoi/HvJqGCYzQLNsJul/7N3MXkV1X5d48InUSIWT8o=";

```suggestion
    hash = "sha256-MQoi/HvJqGCYzQLNsJul/7N3MXkV1X5d48InUSIWT8o=";
```
