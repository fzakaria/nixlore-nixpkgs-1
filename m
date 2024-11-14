From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroscope: init at 1.5.0
Date: Thu, 14 Nov 2024 17:44:52 +0000
Message-ID: <271139.r2436717255@nixpkgs.nixlore.dev>
In-Reply-To: <271139@nixpkgs.nixlore.dev>
References: <271139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271139#pullrequestreview-2436717255
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails due to:
```
Building subPackage ./cmd/pyroscope
# github.com/grafana/pyroscope/cmd/pyroscope
link: github.com/parquet-go/parquet-go/hashprobe/aeshash: invalid reference to runtime.aeskeysched
```
