From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Thu, 21 Dec 2023 02:13:23 +0000
Message-ID: <275384.c1865379364@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1865379364
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that the solution mentioned by @huantianad seems to temporarily resolve the issue. (Thanks! :blush:)

```nix
nix run --impure nixpkgs/452b8162ecc995793d906cde424b652fa3dd1314#steam
```
