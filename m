From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python313Packages.django_5: 5.1.6 -> 5.1.7
Date: Sat, 08 Mar 2025 11:47:22 +0000
Message-ID: <388180.c2708227803@nixpkgs.nixlore.dev>
In-Reply-To: <388180@nixpkgs.nixlore.dev>
References: <388180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388180#issuecomment-2708227803
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is not evaling due to mypy not being compatible. https://logs.ofborg.org/?key=nixos/nixpkgs.388180&attempt_id=940e4acb-ea7c-4beb-b1f2-ab34812adfa5

Let's backport: eaff3f220765d87f7c3b18df4e3ca36cc6d38296?
