From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: 1.37.5 -> 1.39.1
Date: Sun, 30 Jun 2024 05:07:59 +0000
Message-ID: <323527.c2198435404@nixpkgs.nixlore.dev>
In-Reply-To: <323527@nixpkgs.nixlore.dev>
References: <323527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323527#issuecomment-2198435404
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also update the metadata to reflect the new homepage url. I noticed another bug/issue, aspell does not seem to find the dictionaries, should it be aspellWithDicts instead?

```
Non-fatal indexing message: 
aspell : aspell dictionary creation command failed: /nix/store/4nvr02azhk114wm1jchp7h8g1qn28kkr-aspell-0.60.8.1/bin/aspell --lang=en --encoding=utf-8 create master /home/username/.recoll/aspdict.en.rws One possible reason might be missing language data files for lang = en.
```
