From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Sun, 04 Aug 2024 15:14:09 +0000
Message-ID: <284361.r2217770079@nixpkgs.nixlore.dev>
In-Reply-To: <284361@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#pullrequestreview-2217770079
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Commits messages should be:

```
python31{1,2}Packages.spectra: init at 0.0.11
python31{1,2}Packages.multiqc: init at 1.19
```

This way ofborg (our CI runner) will build all relevant attributes automatically, to all platforms.
