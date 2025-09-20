From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luwen: init at 0.7.13
Date: Sat, 20 Sep 2025 19:08:02 +0000
Message-ID: <422620.c3315179966@nixpkgs.nixlore.dev>
In-Reply-To: <422620@nixpkgs.nixlore.dev>
References: <422620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422620#issuecomment-3315179966
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem like any of the binaries provided are a main binary. This correct @RossComputerGuy ?

That's because luwen is a collection of tools and a few demos. The closest to a "main binary" would be the Prometheus exporter which I do plan on adding NixOS integration with in the future.
