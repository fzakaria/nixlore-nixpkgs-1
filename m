From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim-language-server
Date: Sun, 09 Feb 2025 07:30:17 +0000
Message-ID: <380470.c2646107167@nixpkgs.nixlore.dev>
In-Reply-To: <380470@nixpkgs.nixlore.dev>
References: <380470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380470#issuecomment-2646107167
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know enough about home-manager to help you, but I believe you should be able tell it to use a certain fork / branch of Nixpkgs. Use the branch of my PR. If you use flakes, you should be able to do something like this:

```
--override-input nixpkgs github:doronbehar/pkg/vim-language-server
```
