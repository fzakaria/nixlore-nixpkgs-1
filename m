From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(python): better UX output on promoted packages
Date: Fri, 05 Apr 2024 13:09:31 +0000
Message-ID: <301833.rc1553607313@nixpkgs.nixlore.dev>
In-Reply-To: <301833.patch.d4753111c018@nixpkgs.nixlore.dev>
References: <301833@nixpkgs.nixlore.dev> <301833.patch.d4753111c018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301833#discussion_r1553607313
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -35,16 +35,16 @@ in
>  mapAliases ({
>    abodepy = jaraco-abode; # added 2023-02-01
>    acebinf = throw "acebinf has been removed because it is abandoned and broken."; # Added 2023-05-19
> -  adafruit-nrfutil = throw "adafruit-nrfutil has been promoted to a top-level attribute."; # Added 2023-11-19
> +  adafruit-nrfutil = throw "adafruit-nrfutil has been promoted to a top-level attribute name pkgs.adafruit-nrfutil."; # Added 2023-11-19

```suggestion
  adafruit-nrfutil = throw "adafruit-nrfutil has been promoted to a top-level attribute name:`'pkgs.adafruit-nrfutil`."; # Added 2023-11-19
```

And similar formatting I'd say so that it renders well.
