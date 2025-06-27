From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-signoff: init at 0.2.1
Date: Fri, 27 Jun 2025 07:42:16 +0000
Message-ID: <420446.rc2171062971@nixpkgs.nixlore.dev>
In-Reply-To: <420446.patch.0619df716ed7@nixpkgs.nixlore.dev>
References: <420446@nixpkgs.nixlore.dev> <420446.patch.0619df716ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420446#discussion_r2171062971
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-signoff/package.nix b/pkgs/by-name/gh/gh-signoff/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Local CI. Sign off on your own work.";
> +    homepage = "https://github.com/basecamp/gh-signoff";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ maikotan ];

```suggestion
  meta = {
    description = "Local CI. Sign off on your own work.";
    homepage = "https://github.com/basecamp/gh-signoff";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ maikotan ];
```
