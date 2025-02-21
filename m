From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appium: init at 2.4.1
Date: Fri, 21 Feb 2025 12:19:17 +0000
Message-ID: <286471.c2674410292@nixpkgs.nixlore.dev>
In-Reply-To: <286471@nixpkgs.nixlore.dev>
References: <286471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286471#issuecomment-2674410292
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eyJhb sorry, i forgot to reply.
We do vendor other lockfiles, but that should really be the last resort.
To get a "clean" lockfile, you need to checkout the repo, delete every node_modules folder and package-lock.json files and run npm install.
