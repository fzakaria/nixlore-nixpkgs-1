From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20231221 -> 20240201
Date: Fri, 02 Feb 2024 14:55:14 +0000
Message-ID: <285578.rc1476162979@nixpkgs.nixlore.dev>
In-Reply-To: <285578.patch.faadee07b654@nixpkgs.nixlore.dev>
References: <285578@nixpkgs.nixlore.dev> <285578.patch.faadee07b654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285578#discussion_r1476162979
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -6,14 +6,14 @@
> [...]
>    pname = "neomutt";
>  
>    src = fetchFromGitHub {
>      owner  = "neomutt";
>      repo   = "neomutt";
>      rev    = version;
> -    sha256 = "sha256-IXly2N/DD2+XBXVIXJw1sE/0eJwbUaONDNRMi7n1T44=";
> +    sha256 = "sha256-1yOjS2uHY66cKhUB9nwnRUpfg9VK5uWU9TcTXbX7shU=";

Minor nit:

```suggestion
    hash = "sha256-1yOjS2uHY66cKhUB9nwnRUpfg9VK5uWU9TcTXbX7shU=";
```

ℹ️ The same change could be made for the `test-file` and `contrib` [below](https://github.com/NixOS/nixpkgs/pull/285578/files#diff-f6b0ff192b29c6d77d458a8d627b07d98bccb5088b959211e883cabc8da788e9R88-R101).
