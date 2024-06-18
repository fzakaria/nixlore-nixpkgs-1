From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wrapCC, wrapBintools: use absolute paths
Date: Tue, 18 Jun 2024 02:31:27 +0000
Message-ID: <314920.c2174835772@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920#issuecomment-2174835772
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure if is relevant, but we found that cmake is adding the `bin` directories of `buildInputs` etc ahead of PATH, which causes issues that seemingly can be fixed by setting CC/CXX to the full path but working on a fix to just not add the bad stuff to the search path.

 https://github.com/NixOS/nixpkgs/pull/318226
