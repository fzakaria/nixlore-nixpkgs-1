From: "schrobingus" <schrobingus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macmon: init at v0.3.3
Date: Tue, 12 Nov 2024 09:43:26 +0000
Message-ID: <354348.c2470056479@nixpkgs.nixlore.dev>
In-Reply-To: <354348@nixpkgs.nixlore.dev>
References: <354348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354348#issuecomment-2470056479
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, I'll move the definition over there.

For reference, this tool is meant to be ran on aarch64 Macs in particular since it's a monitor specifically for Apple Silicon chips. Should I dedicate the architecture in the package, or is it fine as is?

If the former, would I change `lib.platforms.darwin` to `[ "aarch64-darwin" ]`?
