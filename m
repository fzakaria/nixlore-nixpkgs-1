From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS KDE plasma emojis missing in notifications
Date: Sat, 22 Jun 2024 20:19:47 +0000
Message-ID: <321826.c2184177840@nixpkgs.nixlore.dev>
In-Reply-To: <321826@nixpkgs.nixlore.dev>
References: <321826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321826#issuecomment-2184177840
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could not reproduce by `notify-send -u critical '😄'`. It prompts with emoji rendered (though in monochrome). Is emoji in other programs rendered as tofu (boxes as in your screenshot) for you, or is it just in notifications?

> Install plasma 6, in my case:

I don't see any font installed in your code fragment. I don't think any fonts including emojis are installed by default since they are usually quite big in size.

Eg. To install Noto Fonts Color Emoji font, add `fonts.packages = [ pkgs.noto-fonts-color-emoji ];` in your NixOS configuration.
