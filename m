From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 19 May 2025 16:18:45 +0000
Message-ID: <361571.c2891592834@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2891592834
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@williamvds I now have the following:
```
  services = rec {
    pihole-ftl = {
      enable = true;
      settings = {
        webserver = {
          port = 7272;
          api.cli_pw = true;
        };
```
but there is no change, it's still asking for my password as before.
