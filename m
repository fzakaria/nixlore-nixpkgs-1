From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Wed, 22 Jan 2025 20:49:10 +0000
Message-ID: <373461.c2608234025@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2608234025
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder for later (Please ignore)

I just don't want to forget this. This is just for saving the thought. Please ignore it.

On a unrelated note with regard to this PR. We could also maybe do something about this:
```
warning: rerun-cli@0.21.0: Rerun is compiled in release mode without the `nasm` feature activated. Enabling the `nasm` feature is recommended for better video decoding performance. This requires that the `nasm` CLI is installed and available in the current PATH.
```
