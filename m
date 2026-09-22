From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Tue, 22 Sep 2026 14:01:26 +0000
Message-ID: <387072.c5777901577@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-5777901577
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually already a documented policy: https://github.com/NixOS/nixpkgs/blob/d4bff64ad63ff84484ef2204c1328924725c1c82/pkgs/README.md#overrideattrs-and-overridepythonattrs
tl;dr: `override` is fine where it is just using intended interfaces, `overrideAttrs` is considered harmful. Though sometimes it is not viable to avoid it, see e.g. https://github.com/NixOS/nixpkgs/pull/565140 where the proper fix requires a new staging cycle.
