From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 06 Jun 2025 06:35:21 +0000
Message-ID: <406725.c2948248794@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2948248794
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase over latest master and use refactored flags in tests

```
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
```
