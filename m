From: "eu90h" <eu90h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-cloud-discoveryengine: init at 0.13.9
Date: Sun, 15 Jun 2025 16:51:29 +0000
Message-ID: <416506.rc2148502144@nixpkgs.nixlore.dev>
In-Reply-To: <416506.rc2145919167@nixpkgs.nixlore.dev>
References: <416506@nixpkgs.nixlore.dev> <416506.rc2145919167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416506#discussion_r2148502144
X-GitHub-Login: eu90h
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

Apologies. I had done so in commit c362a8e1c58720e735b5c4a01e0b9d6db04dce59 of https://github.com/NixOS/nixpkgs/pull/416029 and ran ahead of the changes actually being merged. I made a commit in this pull that makes the exact same changes.
