From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tea: Install shell completions for bash, zsh and fish
Date: Thu, 15 Aug 2024 15:50:14 +0000
Message-ID: <334848.c2291583749@nixpkgs.nixlore.dev>
In-Reply-To: <334848@nixpkgs.nixlore.dev>
References: <334848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334848#issuecomment-2291583749
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no generation in the binary. Calling `tea shellcompletion bash` simply downloads the file from `contrib`:

```
$ tea shellcompletion bash
Fetching https://gitea.com/gitea/tea/raw/branch/master/contrib/autocomplete.sh

# Run the following commands to install autocompletion (or use --install)
echo 'PROG=tea source "/home/me/.config/tea/autocomplete.sh"' >> ~/.bashrc && source ~/.bashrc
```
