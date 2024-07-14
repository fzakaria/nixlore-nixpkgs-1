From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convert-to-import-cargo-lock: convert to callPackage style and wrap program
Date: Sun, 14 Jul 2024 16:18:32 +0000
Message-ID: <327018.c2227401627@nixpkgs.nixlore.dev>
In-Reply-To: <327018@nixpkgs.nixlore.dev>
References: <327018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327018#issuecomment-2227401627
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see the point of this, honestly. Is there a benefit to exposing this to any downstream Nixpkgs consumer? It's hacky and not really meant for downstream usage...

Updated to leave where it is but update to callPackage style and wrap the program.
