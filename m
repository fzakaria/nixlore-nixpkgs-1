From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: init at 4.8.2
Date: Thu, 10 Apr 2025 08:05:58 +0000
Message-ID: <395941.rc2036762741@nixpkgs.nixlore.dev>
In-Reply-To: <395941.patch.bfc5245bf06f@nixpkgs.nixlore.dev>
References: <395941@nixpkgs.nixlore.dev> <395941.patch.bfc5245bf06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395941#discussion_r2036762741
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/deps.json b/pkgs/by-name/an/animeko/deps.json
> @@ -0,0 +1,3551 @@
> +{
> + "!comment": "This is a nixpkgs Gradle dependency lockfile. For more details, refer to the Gradle section in the nixpkgs manual.",
> + "!version": 1,
> + "https://api.foojay.io": {
> +  "disco/v3": {
> +   "0/distributions": "sha256-sG6guG+2e/vXKgvnOiIPdtJ34JFa8WcTwnOnyphWOqY=",
> +   "0/ids/b2464ba80c230a71ce5ddafc5fef6ac1/redirect": "sha256-akwLX3DrN78jV5VGFikgN25aK+xgSs53uxLCTCPsL1o=",
> +   "0/packages": "sha256-xHQxZOM5t0HsPK8mCGc89GFo30aVY9Do+us3mEBXjqM="

Looks like its hash value has changed from `sha256-sG6guG+2e/vXKgvnOiIPdtJ34JFa8WcTwnOnyphWOqY=` to `sha256-oe9pxEp1n4lbnkhTIqZN9qegyLWctmIviJ/uvrvgx/w=`.

Also, `sha256-xHQxZOM5t0HsPK8mCGc89GFo30aVY9Do+us3mEBXjqM=` -> `sha256-bIRjmWHhlvD7W9r2nLJ7OVYeShqkCrdj+rdNh2j9CWY=`. 

Maybe the dependencies had changed on latest `nixos-unstable` channel? Otherwise, this packaging looks good to me.
