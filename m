From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases.nix: throw aliases before 2022
Date: Sat, 19 Oct 2024 04:23:18 +0000
Message-ID: <349431.rc1807181940@nixpkgs.nixlore.dev>
In-Reply-To: <349431.patch.a9e1f4e0abe8@nixpkgs.nixlore.dev>
References: <349431@nixpkgs.nixlore.dev> <349431.patch.a9e1f4e0abe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349431#discussion_r1807181940
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1232,15 +1232,14 @@ mapAliases {
> [...]
>    packet = throw "packet has been removed as it is no longer working and unmaintained"; # Added 2024-03-29
>    palemoon = throw "palemoon has been dropped due to python2 being EOL and marked insecure. Use 'palemoon-bin' instead"; # Added 2023-05-18
>    pam_usb = throw "'pam_usb' has been removed: abandoned by upstream since 2015."; # Added 2023-10-30
>    paper-note = throw "paper-note has been removed: abandoned by upstream"; # Added 2023-05-03
> -  paperless = paperless-ngx; # Added 2021-06-06
> +  paperless = throw "'paperless' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2024-10-17
>    paperless-ng = paperless-ngx; # Added 2022-04-11
> -  parity = throw "parity, renamed to openethereum, has been terminated by upstream"; # Added 2020-08-01

This is the only differing line, which LGTM
