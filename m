From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Mon, 07 Apr 2025 21:00:32 +0000
Message-ID: <385341.c2784617093@nixpkgs.nixlore.dev>
In-Reply-To: <385341@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#issuecomment-2784617093
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
+
+  # the output that the `include` directory will be put into
+  outputInclude = "headers";
+
```

I would add this under the `outputs =` section.

I don't like these magic fixup scripts that much.
If anyone's wondering, it's
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh
