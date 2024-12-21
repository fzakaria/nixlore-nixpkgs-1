From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] superlu: 5.2.1 -> 7.0.0; openmolcas: unpin Boost
Date: Sat, 21 Dec 2024 14:10:21 +0000
Message-ID: <359050.c2558132869@nixpkgs.nixlore.dev>
In-Reply-To: <359050@nixpkgs.nixlore.dev>
References: <359050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359050#issuecomment-2558132869
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for whatever reason after the update to superlu darwin is segfaulting running tests. not linking to accelerate and using the bias package fixes -- https://github.com/NixOS/nixpkgs/pull/367110

[edit] superlu is using the single precision interface
