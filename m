From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: (re-)export all `builtins` functions
Date: Sun, 12 Jul 2026 14:55:36 +0000
Message-ID: <369215.c4951619664@nixpkgs.nixlore.dev>
In-Reply-To: <369215@nixpkgs.nixlore.dev>
References: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-4951619664
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd still like to know why we don't just simply `lib = builtins // { /* lib definitions */ }`.

If we wanted to hide some builtins (why?), I'd prefer a blocklist (`removeAttrs [ ... ] builtins`) rather than an allowlist.
