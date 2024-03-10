From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `amazon-ec2-amis.nix` is out of date and 23.11 AMIs have not been built yet
Date: Sun, 10 Mar 2024 18:01:59 +0000
Message-ID: <285881.c1987311730@nixpkgs.nixlore.dev>
In-Reply-To: <285881@nixpkgs.nixlore.dev>
References: <285881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285881#issuecomment-1987311730
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is taken care of. Https://nixos.github.io/amis is automatically kept up to date through a GitHub action. There will be no need anymore for human intervention. It will even upload new AMIs for each channel bump within a release. 

The idea is that the homepage will consume https://nixos.github.io/amis/images.json and the `amazon-ec2-amis.nix` will be deprecated or deleted.  I'm in touch with them to make this change.
