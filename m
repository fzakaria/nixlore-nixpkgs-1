From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Sun, 17 Nov 2024 18:25:31 +0000
Message-ID: <355416.c2481417841@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2481417841
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but atleast one wantedBy here is needed, else NixOS module system won't recognise the service AFAIK.
