From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation/feature: How to configure GNOME Remote Desktop
Date: Sun, 30 Jun 2024 08:20:20 +0000
Message-ID: <266774.c2198478389@nixpkgs.nixlore.dev>
In-Reply-To: <266774@nixpkgs.nixlore.dev>
References: <266774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266774#issuecomment-2198478389
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled over this today too.

`grdctl [--headless] enable` complains about an invalid RDP server certificate:

```
[11:15:36:900] [1563785:0017dc89] [ERROR][com.freerdp.crypto] - [x509_utils_from_pem]: BIO_new failed for certificate
RDP server certificate is invalid.
Init TPM credentials failed because No TPM device found, using GKeyFile as fallback.
```

Not sure what's supposed to create these, but it doesn't seem to be happening.
