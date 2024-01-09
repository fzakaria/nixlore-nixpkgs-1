From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cling possibly using outdated libraries
Date: Tue, 09 Jan 2024 01:49:57 +0000
Message-ID: <279428.c1882145634@nixpkgs.nixlore.dev>
In-Reply-To: <279428@nixpkgs.nixlore.dev>
References: <279428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279428#issuecomment-1882145634
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it works with `c++11`, `c++14`, and `c++17`.

Judging by how it refers to `c++2a` as the `'Working draft for ISO C++ 2020' standard`, I wonder if GCC 12.3.0 doesn't fully support this standard.

I looked at https://gcc.gnu.org/projects/cxx-status.html and saw this line:

```
**Important**: Because the ISO C++20 standard is very recent, GCC's support is experimental.
```
