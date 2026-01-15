From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.inputMethod.ibus: add waylandFrontend option
Date: Thu, 15 Jan 2026 14:35:34 +0000
Message-ID: <384689.c3755183269@nixpkgs.nixlore.dev>
In-Reply-To: <384689@nixpkgs.nixlore.dev>
References: <384689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384689#issuecomment-3755183269
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently have

```nix
  environment.variables = {
    GTK_IM_MODULE = lib.mkForce "";
  };
```

And no popup in GNOME. Almost a year with no issues.

---

If this thing doesn't work, then it's the problem with all input methods. Though, the only one with the workaround is `fcitx5`. Here and in home-manager modules.

So, I think it's better to open a general issue rather than discussing this directly in the PR.
