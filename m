From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/applications: remove unused arguments
Date: Fri, 26 Jul 2024 09:31:47 +0000
Message-ID: <328741.rc1692776847@nixpkgs.nixlore.dev>
In-Reply-To: <328741@nixpkgs.nixlore.dev>
References: <328741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328741#discussion_r1692776847
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.15.nix b/pkgs/applications/virtualization/xen/4.15.nix

I'd like to avoid diff conflicts with #324693. Since Xen isn't even being built, would it be alright to supersede this by that update PR?
