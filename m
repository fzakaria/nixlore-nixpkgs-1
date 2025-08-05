From: "groakat" <groakat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: vim.customize.vimrcConfig breaks syntax highlighting, completely resets default vim configuration
Date: Tue, 05 Aug 2025 10:50:19 +0000
Message-ID: <301790.c3154695149@nixpkgs.nixlore.dev>
In-Reply-To: <301790@nixpkgs.nixlore.dev>
References: <301790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301790#issuecomment-3154695149
X-GitHub-Login: groakat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue and the workaround above of adding 

```
customRC = ''
            source ${vim}/share/vim/vim*/defaults.vim
          '';
```

worked for me
