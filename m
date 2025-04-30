From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns-ovh: init at 0.0.2
Date: Wed, 30 Apr 2025 20:43:24 +0000
Message-ID: <391397.rc2069412211@nixpkgs.nixlore.dev>
In-Reply-To: <391397.patch.4673fef1ea55@nixpkgs.nixlore.dev>
References: <391397@nixpkgs.nixlore.dev> <391397.patch.4673fef1ea55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391397#discussion_r2069412211
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/providers/ovh/default.nix b/pkgs/tools/networking/octodns/providers/ovh/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  disabledTests = [ "test_apply" ];
> +
> +  meta = {
> +    description = "OVHcloud DNS v6 API provider for octoDNS";
> +    homepage = "https://github.com/octodns/octodns-ovh/";
> +    changelog = "https://github.com/octodns/octodns-ovh/blob/${version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ nifoc ];

```suggestion
    maintainers = with lib.maintainers; [ nifoc ];
    teams = [ lib.teams.octodns ];
```

Could you please add octodns to meta.teams?
