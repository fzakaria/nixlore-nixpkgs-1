From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus : Added openvswitch integration to incus service
Date: Tue, 12 Mar 2024 17:01:58 +0000
Message-ID: <294754.c1992139973@nixpkgs.nixlore.dev>
In-Reply-To: <294754@nixpkgs.nixlore.dev>
References: <294754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294754#issuecomment-1992139973
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I figured it out. It should be `lib.optionals`, not `lib.optional`.
