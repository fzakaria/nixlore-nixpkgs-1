From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-kiara: init at 0-unstable-2024-07-07
Date: Thu, 31 Oct 2024 21:10:04 +0000
Message-ID: <324404.rc1825167124@nixpkgs.nixlore.dev>
In-Reply-To: <324404.rc1823815861@nixpkgs.nixlore.dev>
References: <324404@nixpkgs.nixlore.dev> <324404.rc1823815861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324404#discussion_r1825167124
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-kiara/package.nix b/pkgs/by-name/st/stardust-xr-kiara/package.nix

Since there is no version command, I can't add a `versionTest`. However, I did add a test to ensure that `kiara --help` runs.
