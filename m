From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.custom-components.garmin_connect: 0.2.22 -> 0.2.30
Date: Mon, 10 Feb 2025 16:08:38 +0000
Message-ID: <377725.r2606391981@nixpkgs.nixlore.dev>
In-Reply-To: <377725@nixpkgs.nixlore.dev>
References: <377725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377725#pullrequestreview-2606391981
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

---

aside:

@matthiasbeyer do you use this with MFA? 

Currently, I am manually setting token directory:

```nix
  systemd.services.home-assistant.environment = {                                                                                                                                                                                                                           
    GARMINTOKENS = "/var/lib/hass/garth";                                                                                                                                                                                                                                   
  };
```

I might follow up in another PR, but wondered what your solution was. It may also be worth waiting and seeing what the native support `garmin_connect` will supply (on the roadmap from what I can tell, this is just an undocumented work around)

Reviewed-by: dmadisetti <dmadisetti@users.noreply.github.com>
