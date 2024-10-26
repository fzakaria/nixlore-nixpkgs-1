From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pynetbox: 7.4.0 -> 7.4.1
Date: Sat, 26 Oct 2024 13:29:18 +0000
Message-ID: <351341.c2439585042@nixpkgs.nixlore.dev>
In-Reply-To: <351341@nixpkgs.nixlore.dev>
References: <351341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351341#issuecomment-2439585042
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requests directly depends on urllib3, so the only thing they're adding is a version constraint. Urllib3 2.2.3 is currently on staging-next.
