From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_[Backport_release_24.11]_akkoma_3.12.2_?= =?utf-8?q?=E2=86=92_3.15.1?=
Date: Sun, 23 Mar 2025 20:11:38 +0000
Message-ID: <389560.c2746396843@nixpkgs.nixlore.dev>
In-Reply-To: <389560@nixpkgs.nixlore.dev>
References: <389560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389560#issuecomment-2746396843
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.13.3 technically contains two breaking changes:

```
BREAKING
    Minimum PostgreSQL version is raised to 12
    Swagger UI moved from /akkoma/swaggerui/ to /pleroma/swaggerui/
```

I don't think we need to be concerned about those, though.
