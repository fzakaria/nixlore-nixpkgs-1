From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Hardware enablement policies in nixpkgs
Date: Thu, 04 Apr 2024 13:52:53 +0000
Message-ID: <301541.c2037283627@nixpkgs.nixlore.dev>
In-Reply-To: <301541@nixpkgs.nixlore.dev>
References: <301541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301541#issuecomment-2037283627
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reading trough the lines, the problem you want to solve is to improve the quality of nixos-generate-config. Is that correct?

Not really, this is about hardware enablement policies in general, `nixos-generate-config` improvements would be a step / sub-issue of this one, yes.

At least, having `ngc` able to add more known profiles/tweaks based on nixpkgs and maybe... nixos-hardware with a warning this comes from a community source with less quality standards, etc.
