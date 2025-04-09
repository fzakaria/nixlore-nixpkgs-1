From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: python3Packages.pyqt5
Date: Wed, 09 Apr 2025 14:26:50 +0000
Message-ID: <383885.c2789928699@nixpkgs.nixlore.dev>
In-Reply-To: <383885@nixpkgs.nixlore.dev>
References: <383885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383885#issuecomment-2789928699
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weird thing is when I decompress the whl files and compare with diffoscope there's no actual difference 😩

hmmm are you sure there's no timestamp differences in there? On linux I got things like:

```
| │ -644412 Modification Time     5A896196 (1518952854) 'Wed Apr  9 12:12:44 2025'
│ │ +644412 Modification Time     5A896303 (1518953219) 'Wed Apr  9 12:24:06 2025'
```

... from zipdetails, but perhaps there's some problem with zipdetails in diffoscope on mac.
