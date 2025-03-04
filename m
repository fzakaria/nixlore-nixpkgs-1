From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Tue, 04 Mar 2025 14:42:59 +0000
Message-ID: <385259.c2697886032@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2697886032
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER did you do anything in `patchcil` to help with this sort of thing?  I assume it could also be a problem when patching `DllImport`, or when patching C# in other places (e.g. `avalonia`).

Nope, there's no sane way to detect libraries and/or libraries embedded in strings since it'd require advanced flow analysis as well as other types of things which would be extremely slow and complicated.
