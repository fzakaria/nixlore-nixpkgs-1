From: "kwaa" <kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hatsu: init at 0.2.0
Date: Sun, 16 Jun 2024 04:46:29 +0000
Message-ID: <320173.c2171044406@nixpkgs.nixlore.dev>
In-Reply-To: <320173@nixpkgs.nixlore.dev>
References: <320173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320173#issuecomment-2171044406
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builds fine, but fails at runtime; not sure how this is meant to be tested/used

The environments `HATSU_PRIMARY_ACCOUNT` and `HATSU_DOMAIN` need to be set.
This is a simple example:

```bash
HATSU_PRIMARY_ACCOUNT="kwaa.dev" HATSU_DOMAIN="hatsu.local" nix run .#hatsu
```

The service will run at http://localhost:3939. (OpenAPI: http://localhost:3939/swagger-ui)
Other environments: https://hatsu.cli.rs/admins/environments.html
