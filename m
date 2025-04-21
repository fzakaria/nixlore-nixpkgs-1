From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nodejs*: fix test failure on darwin on latest MacOS 15.4
Date: Mon, 21 Apr 2025 09:02:41 +0000
Message-ID: <400401.c2817985810@nixpkgs.nixlore.dev>
In-Reply-To: <400401@nixpkgs.nixlore.dev>
References: <400401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400401#issuecomment-2817985810
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why it's not picking up nodejs_23 as well

This is because I manually specified the packages to build in Nixpkgs-review to reduce the load on GitHub actions.
