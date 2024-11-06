From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: init at 1.11.0
Date: Wed, 06 Nov 2024 10:33:44 +0000
Message-ID: <353720.rc1830770282@nixpkgs.nixlore.dev>
In-Reply-To: <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
References: <353720@nixpkgs.nixlore.dev> <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353720#discussion_r1830770282
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "temporalio.worker"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Temporal Python SDK";
> +    homepage = "https://temporal.io/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jpds ];

```suggestion
  meta = {
    description = "Temporal Python SDK";
    homepage = "https://temporal.io/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ jpds ];
```
