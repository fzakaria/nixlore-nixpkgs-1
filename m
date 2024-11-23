From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pgvecto-rs: 0.3.0 -> 0.4.0
Date: Sat, 23 Nov 2024 09:59:06 +0000
Message-ID: <357677.c2495423010@nixpkgs.nixlore.dev>
In-Reply-To: <357677@nixpkgs.nixlore.dev>
References: <357677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357677#issuecomment-2495423010
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I've made `openssl` a buildInput on darwin as well, and removed `darwin.apple_sdk.frameworks.Security`. Let me know if it builds or if I need to add `darwin.apple_sdk.frameworks.Security` back (the nixpkgs manual makes it seem like it doesn't do anything anymore :thinking:).

> You may see references to darwin.apple_sdk.frameworks. This is the legacy SDK pattern, and it is being phased out. All packages in darwin.apple_sdk, darwin.apple_sdk_11_0, and darwin.apple_sdk_12_3 are stubs that do nothing. If your derivation references them, you can delete them. The default SDK should be enough to build your package.
>
> Note: the new SDK pattern uses the name apple-sdk to better align with Nixpkgs naming conventions. The legacy SDK pattern uses apple_sdk. You always know you are using the old SDK pattern if the name is apple_sdk.
