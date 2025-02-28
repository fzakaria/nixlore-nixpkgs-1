From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: xiaomi_home ping core dumps cause of capset
Date: Fri, 28 Feb 2025 03:03:27 +0000
Message-ID: <383276.c2689603420@nixpkgs.nixlore.dev>
In-Reply-To: <383276@nixpkgs.nixlore.dev>
References: <383276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383276#issuecomment-2689603420
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
> You probably configured some components in the UI that aren't listed in there.


Actually I have an almost empty UI config, following is it:

```nix
    services.home-assistant.lovelaceConfigWritable = false;
    services.home-assistant.lovelaceConfig = {
      title = "My Awesome Home (111)";
      views = [ {
        title = "Example (222)";
        cards = [ {
          type = "markdown";
          title = "Lovelace (333)";
          content = "Welcome to your **Lovelace UI**. (444)";
        } ];
      } ];
    };
```
