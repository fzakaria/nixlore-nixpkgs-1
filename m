From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.datashape: fix
Date: Thu, 23 May 2024 07:47:35 +0000
Message-ID: <313855.r2073134513@nixpkgs.nixlore.dev>
In-Reply-To: <313855@nixpkgs.nixlore.dev>
References: <313855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313855#pullrequestreview-2073134513
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a couple of other modules to build with 

```
  postPatch = ''
    # Remove vendorized versioneer.py
    rm versioneer.py
  '';
```

and `build-system = [ ..., versioneer ]`.
