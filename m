From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuget-to-json: fix silent error after curl update
Date: Tue, 18 Mar 2025 11:09:34 +0000
Message-ID: <390928.c2732768947@nixpkgs.nixlore.dev>
In-Reply-To: <390928@nixpkgs.nixlore.dev>
References: <390928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390928#issuecomment-2732768947
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `$(nix-build -A vrcadvert.fetch-deps)`, exit code is 0 and deps.json gets regenerated
