From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 25 Jul 2024 22:03:18 +0000
Message-ID: <314440.c2251477416@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2251477416
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW. It would be great if:

```
+    settings = {
+        "web" = {
+          "pinned" = {
+            "repositories" = [
+              "rad:z2eeB9LF8fDNJQaEcvAWxQmU7h2PG"
+            ];
+          };
+        };
+    };
```

could just have its own key. What do you think?
