From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gnomeExtensions.gsconnect: patch also gsconnect-preferences executable script
Date: Thu, 19 Dec 2024 14:59:04 +0000
Message-ID: <366563.c2554464596@nixpkgs.nixlore.dev>
In-Reply-To: <366563@nixpkgs.nixlore.dev>
References: <366563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366563#issuecomment-2554464596
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HMM I'm seeing this on `master` too. @jtojnar ran:

```
gnome-extensions prefs gsconnect@andyholmes.github.io
```

But you'd have to launch a GNOME session with this derivation of the extension I'm pretty sure...
