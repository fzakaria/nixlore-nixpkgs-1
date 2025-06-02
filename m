From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Mon, 02 Jun 2025 21:39:26 +0000
Message-ID: <368929.c2932601627@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2932601627
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel a little concern about removing the platforms, since I believe upstream only supports x86_64-linux. Most of the code should build on aarch64-linux too, but if I remember correctly, there’s a submodule that probably won’t (I’d have to double-check which one).

It cross-compiled to aarch64-linux on my end, but I didn't do any testing.
