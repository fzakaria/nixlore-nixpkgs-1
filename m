From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.82.0 -> 0.82.1-15
Date: Sun, 02 Mar 2025 09:49:52 +0000
Message-ID: <386258.c2692650114@nixpkgs.nixlore.dev>
In-Reply-To: <386258@nixpkgs.nixlore.dev>
References: <386258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386258#issuecomment-2692650114
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `0.82.1-15` is a tag but there is no official release of that yet. Looks like release candidates for an upcoming `0.82.1` to me?

Passthru tests for this package also have issues :disappointed: 

Local execution of passthru tests for `x86_64-linux` works without issues. Just a deprecation warning for an environment variable:
```
outline # [   47.081781] outline-start[1266]: The environment variable MAXIMUM_IMPORT_SIZE is deprecated and will be removed in a future release. Use FILE_STORAGE_IMPORT_MAX_SIZE instead
```
