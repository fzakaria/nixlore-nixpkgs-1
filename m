From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] athens: init at 0.12.1
Date: Sun, 05 Nov 2023 20:51:35 +0000
Message-ID: <265349.r1714054454@nixpkgs.nixlore.dev>
In-Reply-To: <265349@nixpkgs.nixlore.dev>
References: <265349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265349#pullrequestreview-1714054454
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the module locally with the following configuration:

```nix
  services.athens = {
    enable = true;
    storageType = "disk";
    diskStorageRoot = "/var/lib/athens";
    downloadURL = "https://proxy.golang.org";
    downloadMode = "async_redirect";
  };
```

Works great!
