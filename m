From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 04 Jan 2024 19:15:38 +0000
Message-ID: <278704.r1804825634@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#pullrequestreview-1804825634
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My 2 cents would be to create a `nextcloud-backup.nix` and extend the NextCloud module from there so that the maintenance of the backupping system is not pushed to the existing NextCloud maintainers.

For the testing, I think there should be something that checks for the availability of the backup option.

I need to think a bit more about this design to see how we can make this optimal for nixpkgs inclusion.
