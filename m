From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: fix `security.sudo.package`
Date: Thu, 26 Oct 2023 19:01:05 +0000
Message-ID: <263475.c1781731739@nixpkgs.nixlore.dev>
In-Reply-To: <263475@nixpkgs.nixlore.dev>
References: <263475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263475#issuecomment-1781731739
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly we can also remove line 9 inherit of the sudo package. I did just a short scroll over the file, but it looked quite unused now (which is good 😊).

Done (and re-evaluated `nixosTests.sudo`) thanks for the catch
