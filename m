From: "EmergentMind" <EmergentMind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Tue, 26 Nov 2024 17:36:45 +0000
Message-ID: <310484.rc1858979185@nixpkgs.nixlore.dev>
In-Reply-To: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1858979185
X-GitHub-Login: EmergentMind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -57,9 +57,9 @@ let
>      The options {option}`hashedPassword`,
>      {option}`password` and {option}`hashedPasswordFile`
>      controls what password is set for the user.

Possibly worth making a grammar correction here: "controls" should be "control"
