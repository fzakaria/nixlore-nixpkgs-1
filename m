From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brevo-python: init at 1.1.2; python3Packages.june-analytics-python: init at unstable-2022-07-26; python3Packages.livekit-protocol: init at 1.0.2; python3Packages.livekit-api: init at 1.0.2
Date: Sat, 26 Apr 2025 11:15:26 +0000
Message-ID: <400817.rc2061263214@nixpkgs.nixlore.dev>
In-Reply-To: <400817.rc2061108728@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev> <400817.rc2061108728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817#discussion_r2061263214
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/june-analytics-python/default.nix b/pkgs/development/python-modules/june-analytics-python/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  requests,
> +  monotonic,
> +  backoff,
> +}:
> +
> +buildPythonPackage {
> +  pname = "june-analytics-python";
> +  version = "unstable-2022-07-26";

It is not.
The release you send is a release from march 2022 whereas the commit in the file in from july 2022.
And the release comes from the repo of segmentio and not from juneHQ, so it does not include changes from juneHQ.
