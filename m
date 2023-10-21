From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: use mkEnableOption
Date: Sat, 21 Oct 2023 17:57:52 +0000
Message-ID: <262565.c1773878637@nixpkgs.nixlore.dev>
In-Reply-To: <262565@nixpkgs.nixlore.dev>
References: <262565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262565#issuecomment-1773878637
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I can certainly understand that but OTOH I have rarely seen an instance where it's necessary. Even then patterns like the `mkEnableOption "foo" // { description = "whatever"; }` I used here aswell are possible and I don't think that's too bad.
