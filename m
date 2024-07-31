From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Wed, 31 Jul 2024 21:14:18 +0000
Message-ID: <326406.c2261474051@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2261474051
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CoreData should probably include CloudKit as one of its propagated frameworks. I submitted https://github.com/NixOS/nixpkgs/pull/331378 to fix that. The IOKit issue is probably the same as the Rust issue. Are you using `overrideSDK`?
