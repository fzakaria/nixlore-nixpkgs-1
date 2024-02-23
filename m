From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Fri, 23 Feb 2024 23:30:37 +0000
Message-ID: <281192.c1962134225@nixpkgs.nixlore.dev>
In-Reply-To: <281192@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#issuecomment-1962134225
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add the source files from `sql/upgrade` to the output? E.g.,
```
  postInstall = ''
    cp sql/upgrade/* $out/share/postgresql/extension/
  '';
```
