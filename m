From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.sofa: init at 2024-04-30
Date: Thu, 02 May 2024 13:44:22 +0000
Message-ID: <308073.r2035790875@nixpkgs.nixlore.dev>
In-Reply-To: <308073@nixpkgs.nixlore.dev>
References: <308073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308073#pullrequestreview-2035790875
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately does not build for me:
```
       > Missing dependencies for sofa 0.4.0-0:
       >    compat53 >= 0.13 (not installed)
```
This is rather strange as the dependency does seem to be declared.
