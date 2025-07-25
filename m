From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.2 -> 2.6.3
Date: Fri, 25 Jul 2025 12:16:15 +0000
Message-ID: <411875.c3117567349@nixpkgs.nixlore.dev>
In-Reply-To: <411875@nixpkgs.nixlore.dev>
References: <411875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411875#issuecomment-3117567349
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DynamicUser and shared RuntimeDirectory are the cause of the problems.

Introducing a static user/group allocation fixes this.
