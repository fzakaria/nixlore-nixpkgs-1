From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Tue, 19 Mar 2024 20:17:54 +0000
Message-ID: <281576.c2008055504@nixpkgs.nixlore.dev>
In-Reply-To: <281576@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#issuecomment-2008055504
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually... I maybe just did something stupid:

1. I should've explicitly consulted with @jonringer about https://github.com/NixOS/nixpkgs/pull/297212
2. https://github.com/NixOS/nixpkgs/pull/297218 now would need to be updated to already populate `aliases.nix`
