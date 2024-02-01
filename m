From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WezTerm lost bunderIdentifier in macOS `InputMethodKit`
Date: Thu, 01 Feb 2024 06:57:18 +0000
Message-ID: <285466.c1920630644@nixpkgs.nixlore.dev>
In-Reply-To: <285466@nixpkgs.nixlore.dev>
References: <285466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285466#issuecomment-1920630644
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rime/squirrel/issues/814

Reproduce with squirrel:

1. install squirrel
2. install wezterm from nix
3. config squirrel with
```yaml
patch:
  app_options:
    com.github.wez.wezterm:
      ascii_mode: true
      vim_mode: true
```
4. enable squirrel, open vim, edit, and press `ESC`, squirrel still enable
