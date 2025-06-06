From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: localized meta
Date: Fri, 06 Jun 2025 18:46:55 +0000
Message-ID: <414570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414570
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that a couple repos in NUR add a Chinese translation of the description  to the end of the description. It would be great if we could add a `localeOverrides` meta-attribute with the following semantics:

```nix
description = "a package";
longDescription = ''
  a long description of the package
'';
...
localeOverrides = {
  fr = {
    # Sorry if my French here is rusty,  it's been a while since I've practiced
    description = "un paquet";
    longDescription = ''
      une description du paquet
    '';
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414570
