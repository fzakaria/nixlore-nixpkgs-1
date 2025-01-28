From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: support other registries
Date: Tue, 28 Jan 2025 14:09:05 +0000
Message-ID: <377558.c2619110635@nixpkgs.nixlore.dev>
In-Reply-To: <377558@nixpkgs.nixlore.dev>
References: <377558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377558#issuecomment-2619110635
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUIC you're saying that you want to fetch all crates-io sources from a different download link.

Note, that this is not exactly the same as the TODO comment, which is about the case where the lockfile itself is using a different registry.

Before fetchCargoVendor I'm assuming you still had the same connectivity issues.

Could you provide examples with fetchCargoTarball and importCargoLock? (assuming they support it)
