From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move xorg packages to own files
Date: Sun, 22 Oct 2023 19:38:01 +0000
Message-ID: <262669.rc1367958833@nixpkgs.nixlore.dev>
In-Reply-To: <262669@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669#discussion_r1367958833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -1779,11 +1779,11 @@ self: with self; {
>    # THIS IS A GENERATED FILE.  DO NOT EDIT!

Can we move this to another PR to be merged faster?
