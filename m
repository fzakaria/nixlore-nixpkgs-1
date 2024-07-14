From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird-128: init at 128.0esr (+refactor)
Date: Sun, 14 Jul 2024 07:53:23 +0000
Message-ID: <326873.rc1677067324@nixpkgs.nixlore.dev>
In-Reply-To: <326873.rc1677019323@nixpkgs.nixlore.dev>
References: <326873@nixpkgs.nixlore.dev> <326873.rc1677019323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326873#discussion_r1677067324
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -51,6 +45,30 @@ rec {
>        })];
>      });
>    };

By my reading they just patched their vendored copy of ICU.  We could choose to use the vendored one.  The upstream ticket seems unresolved: https://unicode-org.atlassian.net/browse/ICU-22132
