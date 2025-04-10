From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Thu, 10 Apr 2025 20:32:51 +0000
Message-ID: <394969.c2795097580@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2795097580
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So as you have a combined cups  progs, i blindly assume that you have setup printing similar to

```nix
    printing = {
      enable = true;
      browsed.enable = false;
      listenAddresses = [ "localhost:631" ];
      drivers = [ pkgs.epson-escpr2 ];
    };

```

which was one question.

But then i am not sure, as i can not reproduce that on my setup.
