From: "anatawa12" <anatawa12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: 1.5.2 -> 1.8.0
Date: Sun, 19 May 2024 07:23:40 +0000
Message-ID: <302297.c2119132810@nixpkgs.nixlore.dev>
In-Reply-To: <302297@nixpkgs.nixlore.dev>
References: <302297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302297#issuecomment-2119132810
X-GitHub-Login: anatawa12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I did not notice that comment was updated. I saw the log file from faq and the old manifest file was building litedb module which requires dotnet and is not required for vrc-get with default features. In this pr, vrc-get is not downloaded from github so litedb module is not built. Thank you for providing information.

https://nixpkgs-update-logs.nix-community.org/vrc-get/2024-04-06.log
