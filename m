From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.llama-index-readers-file: 0.4.3 -> 0.4.4
Date: Fri, 07 Feb 2025 12:16:05 +0000
Message-ID: <378222.c2642763005@nixpkgs.nixlore.dev>
In-Reply-To: <378222@nixpkgs.nixlore.dev>
References: <378222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378222#issuecomment-2642763005
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to the update, but fails to build on master after the staging-next merge
```console
       > Checking runtime dependencies for llama_index_readers_file-0.4.4-py3-none-any.whl
       >   - striprtf<0.0.27,>=0.0.26 not satisfied by version 0.0.28
```
