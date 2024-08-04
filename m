From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic service cannot find cat or pg_dump
Date: Sun, 04 Aug 2024 12:29:18 +0000
Message-ID: <329602.c2267526392@nixpkgs.nixlore.dev>
In-Reply-To: <329602@nixpkgs.nixlore.dev>
References: <329602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329602#issuecomment-2267526392
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for your pg_dump command not found, I suggest change it into

This works, but I'm curious why it's not the default? As is, the service doesn't work for postgres dumps?
