From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Sun, 02 Nov 2025 16:40:14 +0000
Message-ID: <418378.c3478093738@nixpkgs.nixlore.dev>
In-Reply-To: <418378@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#issuecomment-3478093738
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: While testing my personal infra with 25.11 I noticed this feature breaks notify_push until a user is created, but I made a fix: https://github.com/nextcloud/notify_push/pull/667
Let's hope it gets merged and released soon, so this works correctly with notify_push here.
