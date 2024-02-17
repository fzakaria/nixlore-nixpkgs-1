From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: Add --display=short build flag
Date: Sat, 17 Feb 2024 02:37:09 +0000
Message-ID: <289351.c1949613486@nixpkgs.nixlore.dev>
In-Reply-To: <289351@nixpkgs.nixlore.dev>
References: <289351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289351#issuecomment-1949613486
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the use case for this? To me it seems like it is adding unnecessary noise to the build. If a build fails, Dune should be giving error messages as to why it failed and that is typically the only times we inspect the logs via nix. If the build succeeded, what is the point of inspecting the logs?
