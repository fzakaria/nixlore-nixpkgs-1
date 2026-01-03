From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-delinker-extension: 0.5.1 -> 0.7.0
Date: Sat, 03 Jan 2026 04:08:24 +0000
Message-ID: <424848.rc2658698308@nixpkgs.nixlore.dev>
In-Reply-To: <424848.patch.3295e5b2d8f0@nixpkgs.nixlore.dev>
References: <424848@nixpkgs.nixlore.dev> <424848.patch.3295e5b2d8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424848#discussion_r2658698308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/local-binary-file-toolkit.patch b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/local-binary-file-toolkit.patch
> @@ -0,0 +1,23 @@
> [...]
> +-            name = "Authorization"
> +-            value = "Bearer " + project.findProperty("githubToken") as String ?: System.getenv("GITHUB_TOKEN")
> +-		}
> +-        authentication {
> +-            header(HttpHeaderAuthentication)
> +-        }
> ++	flatDir {
> ++		dirs "/path/to/bft"

```suggestion
+		dirs "@binary-file-toolkit@"
```
