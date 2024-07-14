From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird-128: init at 128.0esr (+refactor)
Date: Sun, 14 Jul 2024 04:51:11 +0000
Message-ID: <326873.rc1677019323@nixpkgs.nixlore.dev>
In-Reply-To: <326873.patch.37a7071f1523@nixpkgs.nixlore.dev>
References: <326873@nixpkgs.nixlore.dev> <326873.patch.37a7071f1523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326873#discussion_r1677019323
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
> @@ -51,6 +45,30 @@ rec {
>        })];
>      });
>    };

https://bugzilla.mozilla.org/show_bug.cgi?id=1790071 is closed two years ago; this doesn't seem relevant for 128?
