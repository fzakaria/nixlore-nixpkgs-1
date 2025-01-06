From: "MisterRager" <MisterRager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Update Kubernetes CoreDNS to 1.12.0
Date: Mon, 06 Jan 2025 21:23:07 +0000
Message-ID: <371557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371557
X-GitHub-Login: MisterRager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CoreDNS version `1.12.0` is available, now, which is newer than `1.10.1`, so an update seems worthwhile.  Along with bumping the version, the capability `NET_BIND_SERVICE` is added to the container. CoreDNS moved execution to a non-root user in `1.11.0`, and without this capability, the following error occurs, followed by container death:
```
exec /coredns: operation not permitted
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/371557
base-commit: 6d8d6b77a14dbf71bf7da5a773af52eb31678d5a
