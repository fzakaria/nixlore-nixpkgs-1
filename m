From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pretix gives "Unknown Host" error
Date: Wed, 07 Aug 2024 00:06:40 +0000
Message-ID: <332779.c2272373869@nixpkgs.nixlore.dev>
In-Reply-To: <332779@nixpkgs.nixlore.dev>
References: <332779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332779#issuecomment-2272373869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And `services.pretix.settings.pretix.url`? Basically what you need is

```
services.pretix = {
  nginx.domain = "tickets.example.com";
  settings.pretix.url = "https://tickets.example.com";
};
