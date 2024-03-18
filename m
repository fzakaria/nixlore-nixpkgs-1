From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5.settings.InputMethod Declarative Configuration not working
Date: Mon, 18 Mar 2024 12:55:21 +0000
Message-ID: <296703.c2003836025@nixpkgs.nixlore.dev>
In-Reply-To: <296703@nixpkgs.nixlore.dev>
References: <296703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296703#issuecomment-2003836025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to find the generated config at `/etc/xdg/fcitx5/profile`:

![image](https://github.com/NixOS/nixpkgs/assets/7414843/d3c309a2-811f-43c3-90c5-acbca79e73a1)

@linsui The config seems correct time me. Do you have any idea what might be causing the issue?
