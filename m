From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netbird not using the wireguard kernel module
Date: Sun, 04 May 2025 20:10:33 +0000
Message-ID: <303960.c2849396620@nixpkgs.nixlore.dev>
In-Reply-To: <303960@nixpkgs.nixlore.dev>
References: <303960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303960#issuecomment-2849396620
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work here.  With:
```nix
  services = {
   netbird = {
      ui.enable = true;
      clients.default = {
        name = "netbird";
        port = 51820;
      };
    };
  };
```
I get:
```
Interface type: Kernel
```
