From: "bartman" <bartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim-language-server
Date: Sun, 09 Feb 2025 12:58:43 +0000
Message-ID: <380470.c2646281039@nixpkgs.nixlore.dev>
In-Reply-To: <380470@nixpkgs.nixlore.dev>
References: <380470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380470#issuecomment-2646281039
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you were very close. I had to add the following to my `home-manager switch` command...

```
--override-input nixpkgs github:doronbehar/nixpkgs/pkg/vim-language-server
```

I have a similar issue with `vscode-extensions.vadimcn.vscode-lldb` package.  Given your patch I might be able to work out a way to fix that one.  Is there a way for me to kick off builds on Hydra, or is that for devs?
