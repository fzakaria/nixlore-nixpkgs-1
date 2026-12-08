From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Tue, 08 Dec 2026 14:25:48 +0000
Message-ID: <599227.c7520016387@nixpkgs.nixlore.dev>
In-Reply-To: <599227@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#issuecomment-7520016387
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208142548.SVVEaMgzBz5zg5d3-OjeAh3HTT439wLzdu9Zdjv7PQU@z>

Looking at the package, you should really move that dependency pulling into a seperate file instead of clogging up the package definition with it. It's pretty standard to have a seperate file for dependencies like this

You just also have to remember if you don't want to open a new pr for every update you also need a way to script an auto update
