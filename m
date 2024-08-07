From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hickory-dns: rename from trust-dns
Date: Wed, 07 Aug 2024 23:53:55 +0000
Message-ID: <316466.c2274541038@nixpkgs.nixlore.dev>
In-Reply-To: <316466@nixpkgs.nixlore.dev>
References: <316466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316466#issuecomment-2274541038
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's still passing for me only by changing rl-2311.section.md:
```diff
-  [services.trust-dns](#opt-services.trust-dns.enable).
+  [services.trust-dns](options.html#opt-services.trust-dns.enable).
```

though if you saw it build without that possibly it's an environment thing?

rebased against master, all the same.
