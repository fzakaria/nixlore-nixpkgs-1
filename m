From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.24.3 -> 0.24.4
Date: Sun, 01 Jun 2025 20:03:27 +0000
Message-ID: <409825.c2927804125@nixpkgs.nixlore.dev>
In-Reply-To: <409825@nixpkgs.nixlore.dev>
References: <409825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409825#issuecomment-2927804125
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's simply the nature of fixed output derivations. The store path only depends on the hash (and the name, but the fetchers default that to "source").
