From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: rename from trust-dns
Date: Sun, 11 Aug 2024 08:02:51 +0000
Message-ID: <316466.c2282663948@nixpkgs.nixlore.dev>
In-Reply-To: <316466@nixpkgs.nixlore.dev>
References: <316466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316466#issuecomment-2282663948
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've updated the manual part of the patch to
```diff
- [services.trust-dns](#opt-services.trust-dns.enable).
+ `services.trust-dns`.
```

seems like the safest way to fix the build.
