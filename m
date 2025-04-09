From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: remove unused dependencies
Date: Wed, 09 Apr 2025 10:50:17 +0000
Message-ID: <397276.c2789252698@nixpkgs.nixlore.dev>
In-Reply-To: <397276@nixpkgs.nixlore.dev>
References: <397276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397276#issuecomment-2789252698
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like I just needed to set a flag on strip to make it work on darwin.
I have added comments to the changes.
