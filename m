From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .devcontainer: apply nixfmt-rfc-style on save
Date: Sun, 06 Apr 2025 16:10:16 +0000
Message-ID: <396583.c2781493710@nixpkgs.nixlore.dev>
In-Reply-To: <396583@nixpkgs.nixlore.dev>
References: <396583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396583#issuecomment-2781493710
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>You could also change the nixd,nixfmt-unstable above that to nixd,nixfmt-rfc-style, I think. Trying your fix now.

Initially I though the same thing, however simple replacement didn't work on my env.

My worked patch for that

```diff
-      "packages": "nixd,nixfmt-unstable",
+      "packages": "nixpkgs.nixd,nixpkgs.nixfmt-rfc-style",
+      "useAttributePath": true,
```
