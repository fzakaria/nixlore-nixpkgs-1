From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: init at unstable-2023-11-08
Date: Tue, 02 Jan 2024 22:53:41 +0000
Message-ID: <266138.c1874659943@nixpkgs.nixlore.dev>
In-Reply-To: <266138@nixpkgs.nixlore.dev>
References: <266138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266138#issuecomment-1874659943
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use it?

the following does not work:
```nix
{pkgs, ...}:
{
  services.greetd = {
    enable = true;
    pkgs.cosmic-greeter;
  };
}
``
