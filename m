From: "13621" <13621@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to overwrite / remove engines from searX/NG?
Date: Mon, 23 Dec 2024 14:13:15 +0000
Message-ID: <367641.c2559783610@nixpkgs.nixlore.dev>
In-Reply-To: <367641@nixpkgs.nixlore.dev>
References: <367641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367641#issuecomment-2559783610
X-GitHub-Login: 13621
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can you share your configuration? I can successfully disable engines by setting `inactive = true`, like so:

```nix
services.searx = {
  enable = true;
  settings = {
    use_default_settings = true;
    engines = [
       {
           name = "google";
           inactive = true;
       }
    ];
  };
};
```
