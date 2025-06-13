From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-cloud-discoveryengine: init at 0.13.9
Date: Fri, 13 Jun 2025 19:20:41 +0000
Message-ID: <416506.rc2145919167@nixpkgs.nixlore.dev>
In-Reply-To: <416506.patch.b5d4a5e8b5dc@nixpkgs.nixlore.dev>
References: <416506@nixpkgs.nixlore.dev> <416506.patch.b5d4a5e8b5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416506#discussion_r2145919167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-discoveryengine/default.nix b/pkgs/development/python-modules/google-cloud-discoveryengine/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/googleapis/google-cloud-python/releases/tag/${src.tag}";
> +    description = "Python Client for Google Cloud Discovery Engine API";
> +    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-discoveryengine";
> +    license = lib.licenses.asl20;
> +    maintainers = [
> +      lib.maintainers.eu90h

You need to add yourself to `maintainers/maintainer-list.nix` in a separate commit.
