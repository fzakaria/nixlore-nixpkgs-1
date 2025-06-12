From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prismlauncher`: segfault on launch
Date: Thu, 12 Jun 2025 05:48:12 +0000
Message-ID: <399800.c2965201654@nixpkgs.nixlore.dev>
In-Reply-To: <399800@nixpkgs.nixlore.dev>
References: <399800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399800#issuecomment-2965201654
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
unset QT_PLUGIN_PATH
unset QT_QPA_PLATFORMTHEME
unset QT_STYLE_OVERRIDE
unset QTWEBKIT_PLUGIN_PATH
prismlauncher
```

Does it still crash, or just open with no theme?
