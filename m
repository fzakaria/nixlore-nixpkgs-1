From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Fri, 29 Mar 2024 15:41:00 +0000
Message-ID: <293032.c2027400279@nixpkgs.nixlore.dev>
In-Reply-To: <293032@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#issuecomment-2027400279
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to report that applying the same kind of fix as [1f155dd](https://github.com/NixOS/nixpkgs/commit/1f155ddb2843611aebbf4db822205191583c2884) avoids the TSCUtil issue reported earlier 😃

```
$ nix run --print-build-logs github:nixos/nixpkgs/9c2b58ba88a62967296ea6033b5593c4c5e9e9ab#dockutil -- --version
3.1.3
```

x86_64-darwin 🎉
