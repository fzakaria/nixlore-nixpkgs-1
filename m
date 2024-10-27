From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stravaweblib: init at 0.0.8
Date: Sun, 27 Oct 2024 09:30:50 +0000
Message-ID: <350041.rc1818022260@nixpkgs.nixlore.dev>
In-Reply-To: <350041.patch.f12a3771ac27@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev> <350041.patch.f12a3771ac27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041#discussion_r1818022260
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  pythonImportsCheck = [ "stravaweblib" ];
> +
> +  meta = with lib; {
> +    description = "Python library for extending the Strava v3 API using web scraping";
> +    homepage = "https://github.com/pR0Ps/stravaweblib";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ stv0g ];

```suggestion
  meta = {
    description = "Python library for extending the Strava v3 API using web scraping";
    homepage = "https://github.com/pR0Ps/stravaweblib";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ stv0g ];
```
