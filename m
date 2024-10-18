From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.protobuf: propagate pkgs.protobuf
Date: Fri, 18 Oct 2024 10:44:02 +0000
Message-ID: <349270.rc1806296908@nixpkgs.nixlore.dev>
In-Reply-To: <349270.rc1805499438@nixpkgs.nixlore.dev>
References: <349270@nixpkgs.nixlore.dev> <349270.rc1805499438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349270#discussion_r1806296908
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix

Not my interpretation: the argument passed via `newScope` here is spliced, and the argument passed in overrides isn't
