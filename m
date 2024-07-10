From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Wed, 10 Jul 2024 15:01:24 +0000
Message-ID: <326102.c2220748542@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#issuecomment-2220748542
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anna is getting a hash mismatch:
```console
trying https://web.archive.org/web/20240623122638/https://www.lernsoftware-filius.de/downloads/Setup/filius-2.5.1.zip
…
error: hash mismatch in fixed-output derivation '/nix/store/lay7zwpgqxkcxi20gw2a5a7sdx2zrps1-application-filius-project.xml.drv':
         specified: sha256-EyLoHhshTQYgVDOWPokpDH0AapX3aqtb+fAiWv2G51I=
            got:    sha256-5t7ydlj6r/WyYV4RA7Cwb8MlXINmrTqSMDn6ayeM3Jk=
```
