From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lakectl
Date: Sat, 17 Feb 2024 20:34:30 +0000
Message-ID: <289408.c1950301953@nixpkgs.nixlore.dev>
In-Reply-To: <289408@nixpkgs.nixlore.dev>
References: <289408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289408#issuecomment-1950301953
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is coming from here: https://github.com/treeverse/lakeFS/blob/master/pkg/api/apigen/doc.go
It looks as if it's trying to do some code generation
