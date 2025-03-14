From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: 0.1.11 -> 0.2.0
Date: Fri, 14 Mar 2025 18:43:10 +0000
Message-ID: <389713.c2725490291@nixpkgs.nixlore.dev>
In-Reply-To: <389713@nixpkgs.nixlore.dev>
References: <389713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389713#issuecomment-2725490291
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that with the diff below, it builds and runs on my mac.

```diff
diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index 0d53c89ca031..93e6de1921e6 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -44,7 +44,7 @@ buildBazelPackage rec {
       {
         aarch64-linux = "sha256-ibv49Y0VjAvfTUwxRUH4BmzUvz8J/qfYPGnI5Tw51HA=";
         x86_64-linux = "sha256-VHR08FB4G0LlczWtBb8AdU5tNEzBDNUZpHoB6e3HB1M=";
-        aarch64-darwin = ""; # awaiting ofborg to tell the hash
+        aarch64-darwin = "sha256-5uKCLDJs0tzOJ7YiKP90RIfIYrken3XFyhT5HHdzft0=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
```
