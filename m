From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 1.22.0 -> 1.23.1
Date: Fri, 09 Aug 2024 16:57:42 +0000
Message-ID: <329898.c2278364739@nixpkgs.nixlore.dev>
In-Reply-To: <329898@nixpkgs.nixlore.dev>
References: <329898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329898#issuecomment-2278364739
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AlekSi: From my investigation it seems that the file location (`runtime.Frame.File`) is set to module path `github.com/FerretDB/FerretDB/cmd/ferretdb/main.go` instead of the file path. It might be GOROOT related(?)
