From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: 1.0 -> 1.1.1
Date: Thu, 14 Mar 2024 17:11:39 +0000
Message-ID: <295912.c1997944993@nixpkgs.nixlore.dev>
In-Reply-To: <295912@nixpkgs.nixlore.dev>
References: <295912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295912#issuecomment-1997944993
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending line here is:

```
    ln -s $(pwd)/src/fzftab.mdd zsh-${zsh.version}/Src/Modules/
```
