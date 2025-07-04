From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 2.2.8 -> 3.0.1
Date: Fri, 04 Jul 2025 04:52:06 +0000
Message-ID: <422276.c3034513493@nixpkgs.nixlore.dev>
In-Reply-To: <422276@nixpkgs.nixlore.dev>
References: <422276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422276#issuecomment-3034513493
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one side effect of the git dependency is the update script fails `prefetch-npm-deps` 

https://github.com/NixOS/nixpkgs/blob/1e61ec1c5a6e408b5f4a6aa4be4fb417058d3b54/pkgs/by-name/vu/vue-language-server/update.sh#L26

I have tried to pass `forceGitDeps` as a flag and environment parameter, but it would not work. So r-ryantm is going to fail on the next update attempt if the git dependency persists, unless there is a solution to patch the update script
