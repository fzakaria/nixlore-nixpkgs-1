From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: remove
Date: Sun, 09 Jun 2024 22:19:48 +0000
Message-ID: <318616.rc1632403923@nixpkgs.nixlore.dev>
In-Reply-To: <318616.patch.422b1fdfd0fc@nixpkgs.nixlore.dev>
References: <318616@nixpkgs.nixlore.dev> <318616.patch.422b1fdfd0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318616#discussion_r1632403923
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -528,6 +528,7 @@ mapAliases ({
>    grub = throw "grub1 was removed after not being maintained upstream for a decade. Please switch to another bootloader"; # Added 2023-04-11
>    gtkcord4 = dissent; # Added 2024-03-10
>    gtkpod = throw "'gtkpod' was removed due to one of its dependencies, 'anjuta' being unmaintained"; # Added 2024-01-16
> +  guardian-agent = throw "'guardian-agent' has been removed, as it hasn't been maintained upstream in years and thus has multiple vulnerabilities"; # Added 2024-06-09

```suggestion
  guardian-agent = throw "'guardian-agent' has been removed, as it hasn't been maintained upstream in years"; # Added 2024-06-09
```

Technically, we have no evidence of vulnerabilities - like, say, a CVE entry. Let's be less opinionated.

Is there any other alternative software?
