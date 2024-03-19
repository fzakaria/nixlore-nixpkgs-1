From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.inputstream-adaptive: 20.3.16 -> 20.3.18
Date: Tue, 19 Mar 2024 05:35:02 +0000
Message-ID: <296875.r1945222982@nixpkgs.nixlore.dev>
In-Reply-To: <296875@nixpkgs.nixlore.dev>
References: <296875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296875#pullrequestreview-1945222982
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you.

For reference, I am adding the `ryantm` logs, there doesn't seem to be an "update script"? @aanderse 

```
kodiPackages.inputstream-adaptive 20.3.16 -> 21.4.3-Omega https://github.com/xbmc/inputstream.adaptive/releases
attrpath: kodiPackages.inputstream-adaptive
Checking auto update branch...
No auto update branch exists
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
[rustCrateVersion] No cargoSha256 or cargoHash found
[golangModuleVersion] 
[golangModuleVersion] Not a buildGoModule package with vendorSha256 or vendorHash
[npmDepsVersion] 
[npmDepsVersion] No npmDepsHash
[updateScript] 
[updateScript] skipping because derivation has no updateScript
The diff was empty after rewrites.
```

Reviewed-by: dschrempf <dschrempf@users.noreply.github.com>
