From: "webframp" <webframp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Fri, 11 Apr 2025 19:26:43 +0000
Message-ID: <395169.c2797849764@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2797849764
X-GitHub-Login: webframp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Saboti I'm using home-manager but this still works for me as of right now:

```
  programs.emacs = {
    enable = true;
    package = pkgs.emacs.override { withNativeCompilation = false; };
  };
```
