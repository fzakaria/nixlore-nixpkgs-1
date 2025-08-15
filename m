From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: nixos module uses deprecated --config-dir
Date: Fri, 15 Aug 2025 11:49:23 +0000
Message-ID: <288175.c3191333104@nixpkgs.nixlore.dev>
In-Reply-To: <288175@nixpkgs.nixlore.dev>
References: <288175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288175#issuecomment-3191333104
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the exact same error as OP.

> Aug 14 20:26:16 nas minio[10698]: {"level":"FATAL","time":"2025-08-14T18:26:16.363894521Z","message":"Invalid arguments specified","error":{"message":"Invalid arguments specified","source":["cmd/prepare-storage.go:275:cmd.waitForFormatErasure()"]}}
