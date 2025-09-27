From: "michaelbrusegard" <michaelbrusegard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sat, 27 Sep 2025 07:24:05 +0000
Message-ID: <262427.c3341341820@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3341341820
X-GitHub-Login: michaelbrusegard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fmoda3 I am not getting that far, it fails during the NixOS build because it is unable to find homebridge. Here is a link to the Nix configuration: https://github.com/michaelbrusegard/dotfiles/blob/main/hosts/macchiato/services.nix . Currently I am using the branch directly, but I will remove that and provide you with the proper stack trace. Although the error doesnt say much, only that it cannot find homebridge
