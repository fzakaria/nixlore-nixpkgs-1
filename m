From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Fri, 12 Jul 2024 09:53:50 +0000
Message-ID: <325824.c2225229114@nixpkgs.nixlore.dev>
In-Reply-To: <325824@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#issuecomment-2225229114
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested setting the endpoint with:
```
nix build --expr "with import ./. {}; ente-web.overrideAttrs { publicEndpoint = ''test.com''; }" --impure
```
