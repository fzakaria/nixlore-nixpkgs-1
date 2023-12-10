From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-{web,desktop}: remove due to lack of maintenance
Date: Sun, 10 Dec 2023 18:43:58 +0000
Message-ID: <272270.c1849047091@nixpkgs.nixlore.dev>
In-Reply-To: <272270@nixpkgs.nixlore.dev>
References: <272270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272270#issuecomment-1849047091
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just wanted to drop in that SchildiChat works fine if you override the package like this:
```
(
  schildichat-desktop.override {
    electron = pkgs.electron;
  }
)
```

Could this be seen as an alternative solution?
