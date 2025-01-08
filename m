From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki-init.service from mediawiki module always fails
Date: Wed, 08 Jan 2025 15:35:51 +0000
Message-ID: <371631.c2577976987@nixpkgs.nixlore.dev>
In-Reply-To: <371631@nixpkgs.nixlore.dev>
References: <371631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371631#issuecomment-2577976987
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so uhm, even with this very minimal config, the service fails:
```nix
  services.mediawiki = {
    enable = true;
    webserver = "none";
    passwordFile = "${config.sops.secrets.mediawiki_password.path}";
  };
```

can you send the config you tested with?
