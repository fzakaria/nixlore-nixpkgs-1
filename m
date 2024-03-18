From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cups / cups-browsed is not working with Brother printers
Date: Mon, 18 Mar 2024 16:23:10 +0000
Message-ID: <292819.c2004372264@nixpkgs.nixlore.dev>
In-Reply-To: <292819@nixpkgs.nixlore.dev>
References: <292819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292819#issuecomment-2004372264
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbaechler I found a workaround: restart `cups-browsed`:

```
systemctl restart cups-browsed.service
```

I see a duplicate printer device now, but I was able to print from it:

![Screenshot from 2024-03-18 09-21-35](https://github.com/NixOS/nixpkgs/assets/1253071/97a8b20c-41d0-47a4-b4c3-99ead269925d)
