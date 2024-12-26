From: "jurraca" <jurraca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elixir: modify Elixir license to Apache 2.0
Date: Thu, 26 Dec 2024 16:18:56 +0000
Message-ID: <368372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368372
X-GitHub-Login: jurraca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current license is Eclipse Public license (epl10) which is incorrect. I suspect this was intended to be Erlang Public License, which was the license for OTP versions up to OTP 18. Since the minimum OTP version for Elixir currently is 23, there should be no need to address per-version license in this case.

Elixir license [file](https://github.com/elixir-lang/elixir/blob/main/LICENSE). 
OTP [about page](https://www.erlang.org/about) with note about license change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/368372
base-commit: efd9668e9b64c716a793cac7785e369766b4d7c0
