From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kew: 1.5.2 -> 3.0.0
Date: Mon, 28 Oct 2024 11:12:59 +0000
Message-ID: <351641.c2441291207@nixpkgs.nixlore.dev>
In-Reply-To: <351641@nixpkgs.nixlore.dev>
References: <351641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351641#issuecomment-2441291207
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, turns out the current version does not work either. My relevant configuration:
```nix
  sound.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
```
