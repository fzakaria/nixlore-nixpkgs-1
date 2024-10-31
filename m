From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] one-trick-urchin: init at 1.0.0
Date: Thu, 31 Oct 2024 13:20:39 +0000
Message-ID: <295372.rc1824444516@nixpkgs.nixlore.dev>
In-Reply-To: <295372.patch.b8447f52e09c@nixpkgs.nixlore.dev>
References: <295372@nixpkgs.nixlore.dev> <295372.patch.b8447f52e09c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295372#discussion_r1824444516
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-trick-urchin/package.nix b/pkgs/by-name/on/one-trick-urchin/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A hybrid drum synth modeling gritty lofi beats without sampling.";
> +    homepage = "https://punklabs.com/ot-urchin";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ minijackson ];

```suggestion
  meta = {
    description = "Hybrid drum synth modeling gritty lofi beats without sampling";
    homepage = "https://punklabs.com/ot-urchin";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ minijackson ];
```
