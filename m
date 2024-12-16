From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle fetchDeps is platform-dependent
Date: Mon, 16 Dec 2024 11:42:01 +0000
Message-ID: <365375.c2545395668@nixpkgs.nixlore.dev>
In-Reply-To: <365375@nixpkgs.nixlore.dev>
References: <365375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365375#issuecomment-2545395668
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, in the case of keyboard-layout-editor, we’d need to collect deps.json on all platforms and somehow merge it?

Indeed, that would be the solution. Unless Gradle has some flag to specify the platform to build for.
