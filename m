From: "mortymacs" <mortymacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cato
Date: Mon, 26 Jan 2026 16:07:36 +0000
Message-ID: <338964.c3800394599@nixpkgs.nixlore.dev>
In-Reply-To: <338964@nixpkgs.nixlore.dev>
References: <338964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338964#issuecomment-3800394599
X-GitHub-Login: mortymacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm not sure if it needs to be part of the package, but due to my last issue "Invalid country limitations" where Cato client needed to have write access to the path "/opt/cato/config", I have to follow these step to make it work:

```
sudo mkdir -p /opt/cato/config/
chown -R root:cato-client /opt/cato/
```

It seems this path is hard-coded, and I couldn't find any flag to change it to my desired path.

If you think it's necessary, I can prepare a patch for the package.

Cheers,
Morteza
