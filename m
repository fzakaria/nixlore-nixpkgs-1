From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Tue, 31 Oct 2023 10:13:38 +0000
Message-ID: <262789.rc1377351444@nixpkgs.nixlore.dev>
In-Reply-To: <262789.patch.e13356db8e5b@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.patch.e13356db8e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1377351444
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter3/disable-auto-update.patch b/pkgs/development/compilers/flutter/patches/flutter3/disable-auto-update.patch

Is flutter still using shared.sh? If not I think its section in this patch can be removed
