From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server-library: dns-server-v13.2 -> dns-server-v13.6.0
Date: Sun, 22 Dec 2024 09:26:54 +0000
Message-ID: <364119.c2558391106@nixpkgs.nixlore.dev>
In-Reply-To: <364119@nixpkgs.nixlore.dev>
References: <364119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364119#issuecomment-2558391106
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will *NOT* work. Separating the two packages (DNS and its library) was a mistake (see https://github.com/NixOS/nixpkgs/pull/363529). Therefore, we want to re-join them again -- see https://github.com/NixOS/nixpkgs/pull/365428.
