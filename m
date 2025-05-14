From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Cannot handle `io.element.desktop:` URL
Date: Wed, 14 May 2025 23:44:44 +0000
Message-ID: <407150.c2881839006@nixpkgs.nixlore.dev>
In-Reply-To: <407150@nixpkgs.nixlore.dev>
References: <407150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407150#issuecomment-2881839006
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue and was able to work around it by manually adding the MIME type association to `$XDG_CONFIG_HOME/mimeapps.list`:

```
x-scheme-handler/io.element.desktop=element-desktop.desktop
```
