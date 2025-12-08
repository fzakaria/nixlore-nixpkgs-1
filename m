From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RuntimeError: The Secret Service daemon is neither running nor activatable through D-Bus
Date: Mon, 08 Dec 2025 07:46:58 +0000
Message-ID: <280203.c3625453772@nixpkgs.nixlore.dev>
In-Reply-To: <280203@nixpkgs.nixlore.dev>
References: <280203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280203#issuecomment-3625453772
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need an implementation of [org.freedesktop.secrets](https://www.freedesktop.org/wiki/Specifications/secret-storage-spec/) running.

Please consult the Arch documentation and/or forums on how to do that as this is the NixOS issue tracker and we don't configure stuff imperatively by hand like that here.
