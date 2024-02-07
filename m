From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Wed, 07 Feb 2024 09:04:29 +0000
Message-ID: <274554.c1931576147@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-1931576147
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, both gtk3 and gtk4 settings.ini had the following settings;

```
[Settings]
gtk-icon-theme-name=Adwaita
gtk-theme-name=Adwaita-dark
gtk-application-prefer-dark-theme=0
```

changing to;

```
[Settings]
gtk-icon-theme-name=Adwaita
gtk-theme-name=Adwaita
gtk-application-prefer-dark-theme=1
```

Made things dark again :)
