From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixosTests.kerberos: add test suite for LDAP backend
Date: Thu, 14 Nov 2024 11:28:10 +0000
Message-ID: <337719.c2476110212@nixpkgs.nixlore.dev>
In-Reply-To: <337719@nixpkgs.nixlore.dev>
References: <337719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337719#issuecomment-2476110212
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank sorry if I bother you during these busy branch-off times, but can I have my approval label back? It was just a merge conflict due to the recent automatic migration to `by-name`, the code is exactly the same. I didn't even have to edit it, just let my local Git do its things automatically.

(While we're at it, may I ask you to consider merging this PR, as well? It's just an additional integration test, it can't do anything except improve the quality of Nixpkgs, it must not be backported, and it has been sitting here for almost three months, despite receiving an approval just half a day later. The number of people familiar with this kind of infrastructure is small, so of course there can be only very few reviewers available.)
