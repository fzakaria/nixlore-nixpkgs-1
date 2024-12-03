From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only run if github.repository_owner is NixOS
Date: Tue, 03 Dec 2024 01:49:10 +0000
Message-ID: <360286.c2513361351@nixpkgs.nixlore.dev>
In-Reply-To: <360286@nixpkgs.nixlore.dev>
References: <360286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360286#issuecomment-2513361351
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Please have a look at this. Currently the `codeowners-v2` workflow always fails on nixpkgs fork, like this https://github.com/azuwis/nixpkgs/actions/runs/12116130908
