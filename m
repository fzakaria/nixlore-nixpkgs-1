From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.amazon-ion: 0.10.0 -> 0.11.1; fix build
Date: Wed, 08 Nov 2023 21:24:22 +0000
Message-ID: <266252.c1802702963@nixpkgs.nixlore.dev>
In-Reply-To: <266252@nixpkgs.nixlore.dev>
References: <266252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266252#issuecomment-1802702963
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like in the ion-c subdir (and submodule) there is some cmake code which just executes git and pulls down master of the same files which already exist. removing git means having to extract a version and provide tags somehow.
