From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add configurePostgres option
Date: Thu, 06 Mar 2025 08:49:34 +0000
Message-ID: <386877.c2703191951@nixpkgs.nixlore.dev>
In-Reply-To: <386877@nixpkgs.nixlore.dev>
References: <386877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386877#issuecomment-2703191951
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are many but they are named very inconsistently. Another popular name is database.createLocally.

So let's use `database.createLocally` and add mysql as well or, if needed an assertion here, instead of creating a new schema?
