From: "khsoh" <khsoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migration to nerd-fonts fail
Date: Thu, 28 Nov 2024 03:53:15 +0000
Message-ID: <359731.c2505213032@nixpkgs.nixlore.dev>
In-Reply-To: <359731@nixpkgs.nixlore.dev>
References: <359731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359731#issuecomment-2505213032
X-GitHub-Login: khsoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the fix:

```
fonts.packages = with pkgs;
  [
    nerd-fonts.fira-mono
  ];
```

I think this change in specification should be mentioned in the release notes.
