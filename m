From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgui: fix build on darwin
Date: Thu, 30 May 2024 18:40:02 +0000
Message-ID: <315917.rc1621275122@nixpkgs.nixlore.dev>
In-Reply-To: <315917.patch.d9ebd6bc08b9@nixpkgs.nixlore.dev>
References: <315917@nixpkgs.nixlore.dev> <315917.patch.d9ebd6bc08b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315917#discussion_r1621275122
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imtui/default.nix b/pkgs/development/libraries/imtui/default.nix

> error: boost::bad_format_string: format-string is ill-formed
> https://logs.ofborg.org/?key=nixos/nixpkgs.315917&attempt_id=47a9d1ed-7c3c-476a-8895-f9a2f649e080

Hmm, not sure what is that about
