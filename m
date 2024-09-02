From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts broken for some applications
Date: Mon, 02 Sep 2024 18:34:10 +0000
Message-ID: <338933.c2325189243@nixpkgs.nixlore.dev>
In-Reply-To: <338933@nixpkgs.nixlore.dev>
References: <338933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338933#issuecomment-2325189243
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google-chrome and chromium browsers also show a warning on startup.

```
❯  google-chrome-stable         
Fontconfig error: "/etc/fonts/fonts.conf", line 5: Specification mandates value for attribute yes

Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf

Fontconfig error: "/etc/fonts/fonts.conf", line 5: not well-formed (invalid token)
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
```
