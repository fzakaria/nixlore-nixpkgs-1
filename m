From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape-extensions.textext: 1.11.0 -> 1.11.1
Date: Mon, 24 Mar 2025 13:01:38 +0000
Message-ID: <390483.r2710306711@nixpkgs.nixlore.dev>
In-Reply-To: <390483@nixpkgs.nixlore.dev>
References: <390483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390483#pullrequestreview-2710306711
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with
```
pkgs.mkShell {
  buildInputs = [
    (pkgs.inkscape-with-extensions.override {
      inkscapeExtensions = [
        pkgs.inkscape-extensions.textext
      ];
    })
  ];
}
```

Reviewed-by: raboof <raboof@users.noreply.github.com>
