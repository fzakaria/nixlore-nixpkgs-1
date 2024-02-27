From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Tue, 27 Feb 2024 23:33:48 +0000
Message-ID: <282377.c1967910736@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1967910736
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For pipewire you can use the `extraConfig` option to provide config as a nix attrset (or whatever else will satisfy `json.type`). For wireplumber I'll likely add an `extraConfig` style option as well exactly because using config packages manually isn't very ergonomic. I'm currently debugging an assertion for pipewire and wireplumber that'll tell you this as-needed
