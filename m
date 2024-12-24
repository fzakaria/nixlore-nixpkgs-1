From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Tue, 24 Dec 2024 12:47:30 +0000
Message-ID: <360835.rc1896725010@nixpkgs.nixlore.dev>
In-Reply-To: <360835.patch.54e768e5aee8@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.patch.54e768e5aee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1896725010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix b/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wlcrs";
> +    repo = "huawei_solar";
> +    rev = version;
> +    hash = "sha256-NQusnrXZOmRVVcX6a/GvwOeW62MrkypTG01+y+L6Ihs=";
> +  };
> +
> +  propagatedBuildInputs = [ huawei-solar ];

```suggestion
  dependencies = [ huawei-solar ];
```
