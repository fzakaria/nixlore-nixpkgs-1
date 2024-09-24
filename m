From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add programs.chromium.package back?
Date: Tue, 24 Sep 2024 21:39:15 +0000
Message-ID: <344311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344311
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I looked at a reddit post and several other posts and at one point in time, programs.chromium.package was a thing, why was it removed? and can it be added back? Im sure it was useful for other people but again I dont know why it was removed. Here is what I tried to use it for:
```
    chromium = {
        enable = true;
        package = pkgs.brave;
        extensions = [
          { id = "cjpalhdlnbpafiamejdnhcphjbkeiagm"; }
          { id = "nngceckbapebfimnlniiiahkandclblb"; }
          { id = "mnjggcdmjocbbbhaepdhchncahnbgone"; }
          { id = "eimadpbcbfnmbkopoojfekhnkhdbieeh"; }
       ];
    };

```
And i got the error:
```
       error: The option `programs.chromium.package' does not exist. Definition values:
       - In `/nix/store/b7bnrhlwlcq7x76hj10akkshp9fylgyj-source/configuration.nix': <derivation brave-1.70.117>

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344311
