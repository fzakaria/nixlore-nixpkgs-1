From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relagit: init at 0.16.11
Date: Sat, 07 Feb 2026 21:22:36 +0000
Message-ID: <400061.rc2778093099@nixpkgs.nixlore.dev>
In-Reply-To: <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
References: <400061@nixpkgs.nixlore.dev> <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400061#discussion_r2778093099
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relagit/package.nix b/pkgs/by-name/re/relagit/package.nix

```suggestion
  pnpmDeps = fetchPnpmDeps {
    inherit (finalAttrs) pname version src;
    pnpm = pnpm_9;
    fetcherVersion = 2;
    hash = "sha256-jTlXN7PFbqNo5EAMgspxGzJwbTMry9mKT5GOgXKIFxM=";
  };
```
