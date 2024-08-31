From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] weblate: address additional review on package and dependencies
Date: Sat, 31 Aug 2024 10:54:26 +0000
Message-ID: <338217.rc1739680281@nixpkgs.nixlore.dev>
In-Reply-To: <338217.patch.0c2e3b7e2bce@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev> <338217.patch.0c2e3b7e2bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217#discussion_r1739680281
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix

```nix
changelog = "https://github.com/WeblateOrg/translation-finder/blob/${version}/CHANGES.rst";
```

They also have 2 licenses. Probably best to reflect that?
```nix
licenses = with licenses; [ cc0 gpl3Only ];
```
