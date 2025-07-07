From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.24.0 -> 1.25.0
Date: Mon, 07 Jul 2025 17:07:40 +0000
Message-ID: <423260.c3045955334@nixpkgs.nixlore.dev>
In-Reply-To: <423260@nixpkgs.nixlore.dev>
References: <423260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423260#issuecomment-3045955334
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching must be changed as well:
```console
Running phase: patchPhase
substitute(): ERROR: file 'lib/storage/storage_test.go' does not exist
```
And, even tho all those tests were moved to `lib/logstorage`, they were heavily rewritten and don't have those `time.After()` calls at all
