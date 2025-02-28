From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] onionbalance: init at 0.2.3
Date: Fri, 28 Feb 2025 09:01:03 +0000
Message-ID: <379439.rc1975053031@nixpkgs.nixlore.dev>
In-Reply-To: <379439.patch.b055eda10e92@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev> <379439.patch.b055eda10e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439#discussion_r1975053031
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +    meta = {
> +      description = "Load balancing for onion services";
> +      homepage = "https://gitlab.torproject.org/tpo/onion-services/onionbalance";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [ MulliganSecurity ];
> +      mainProgram = "onionbalance";
> +      changelog = "https://gitlab.torproject.org/tpo/onion-services/onionbalance/-/tags/0.2.3";

```suggestion
      changelog = "https://gitlab.torproject.org/tpo/onion-services/onionbalance/-/tags/${version}";
```
