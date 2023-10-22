From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: set version string
Date: Sun, 22 Oct 2023 17:12:53 +0000
Message-ID: <262771.r1691465438@nixpkgs.nixlore.dev>
In-Reply-To: <262771@nixpkgs.nixlore.dev>
References: <262771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262771#pullrequestreview-1691465438
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

suggestion:

How about we add this?

```nix
passthru.tests.version = testers.testVersion {
  package = dupremove;
  command = "dupremove --version";
  version = "v${version}";
};
```

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
