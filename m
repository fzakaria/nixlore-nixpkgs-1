From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: make default_hostname distribution default
Date: Thu, 28 Nov 2024 08:26:56 +0000
Message-ID: <359571.r2467099878@nixpkgs.nixlore.dev>
In-Reply-To: <359571@nixpkgs.nixlore.dev>
References: <359571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359571#pullrequestreview-2467099878
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**For reference, the relevant /etc/os-release manual page.**
## Distribution-level defaults and metadata
  **`DEFAULT_HOSTNAME=`**
> A string specifying the hostname if [`hostname(5)`](https://www.freedesktop.org/software/systemd/man/latest/hostname.html) is not
> present and no other configuration source specifies the
> hostname. Must be either a single DNS label (a string
> composed of 7-bit ASCII lower-case characters and no spaces
> or dots, limited to the format allowed for DNS domain name
> labels), or a sequence of such labels separated by single
> dots that forms a valid DNS FQDN. The hostname must be at
> most 64 characters, which is a Linux limitation (DNS allows
> longer names).
>
> See [`org.freedesktop.hostname1(5)`](https://www.freedesktop.org/software/systemd/man/latest/org.freedesktop.hostname1.html) for a description of how
> [`systemd-hostnamed.service(8)`](https://www.freedesktop.org/software/systemd/man/latest/systemd-hostnamed.service.html) determines the fallback
> hostname.
>
> Added in version 248.
