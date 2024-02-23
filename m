From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: Add extraArgs option
Date: Fri, 23 Feb 2024 20:58:47 +0000
Message-ID: <274662.r1898920583@nixpkgs.nixlore.dev>
In-Reply-To: <274662@nixpkgs.nixlore.dev>
References: <274662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274662#pullrequestreview-1898920583
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested with some nasty strings:
```
  services.pcscd.enable = true;
  services.pcscd.extraArgs = [ "-c" "we'un" "-\"-ok" "\\r'\$" ];
```
and the service file seems ok.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
