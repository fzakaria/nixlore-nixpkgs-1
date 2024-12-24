From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}.vmr: switch CDN URL
Date: Tue, 24 Dec 2024 18:10:21 +0000
Message-ID: <367825.c2561329979@nixpkgs.nixlore.dev>
In-Reply-To: <367825@nixpkgs.nixlore.dev>
References: <367825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367825#issuecomment-2561329979
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can we fix the:

```
artifactsUrl=https://dotnetcli.azureedge.net/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.$artifactsVersion.centos.9-x64.tar.gz
```

as well so it works if we later remove the substitution below?
