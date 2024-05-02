From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.librosa: 0.10.1 -> 0.10.2
Date: Thu, 02 May 2024 13:17:35 +0000
Message-ID: <308525.c2090479752@nixpkgs.nixlore.dev>
In-Reply-To: <308525@nixpkgs.nixlore.dev>
References: <308525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308525#issuecomment-2090479752
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i.e.
```
patches = [
  (fetchpatch {
    url = "https://patch-diff.githubusercontent.com/raw/librosa/librosa/pull/1766.patch";
    hash = "<hash>";
  })
];
```
