From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-sendxmpp: init at 0.14.1
Date: Sat, 28 Jun 2025 10:03:13 +0000
Message-ID: <420727.rc2173192413@nixpkgs.nixlore.dev>
In-Reply-To: <420727.patch.044e1d941f6f@nixpkgs.nixlore.dev>
References: <420727@nixpkgs.nixlore.dev> <420727.patch.044e1d941f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420727#discussion_r2173192413
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-sendxmpp/package.nix b/pkgs/by-name/go/go-sendxmpp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-nQ2URhkOp0mb4u4IG3wzGIdhP6svDVMctbu2CHQXj2Y=";
> +  };
> +
> +  vendorHash = "sha256-aMhUsYsQvnhEVkWbjbh84bbStQ4b/0ZHEvzEhXSlFyw=";
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = go-sendxmpp;

```suggestion
      package = finalAttrs.finalPackage;
```
