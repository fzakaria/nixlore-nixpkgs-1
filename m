From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: fix timeline options type
Date: Wed, 03 Jul 2024 10:02:57 +0000
Message-ID: <324083.c2205639061@nixpkgs.nixlore.dev>
In-Reply-To: <324083@nixpkgs.nixlore.dev>
References: <324083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324083#issuecomment-2205639061
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit that adds yourself as maintainer has to come first. Or else, the NixOS module will fail eval considering that maintainer doesn't exist.
