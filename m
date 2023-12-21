From: "tompurl" <tompurl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makemkv broken after upgrade to 23.11 - "Failed to execute external program 'ccextractor' from location '/usr/local/bin/ccextractor'"
Date: Thu, 21 Dec 2023 20:55:06 +0000
Message-ID: <273687.c1866916660@nixpkgs.nixlore.dev>
In-Reply-To: <273687@nixpkgs.nixlore.dev>
References: <273687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273687#issuecomment-1866916660
X-GitHub-Login: tompurl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's so weird. When I look in my `~/.MakeMKV/settings.conf` file I see the following:

```
app_Key = "somethingWeird"
app_ccextractor = "/usr/local/bin/ccextractor"
```

I have no idea how or why I had `app_ccextractor` defined. Also, I've used this app for well over a year with previous versions of NixOS and this config file hasn't been edited since December of 2022 :-).

So yes, this does appear to be a config issue on my side @qubitnano . Once I commented out the `app_ccextractor` line everything worked. Thank you for the help!
