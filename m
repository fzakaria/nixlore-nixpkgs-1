From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Mplab X IDE: init at 6.15
Date: Fri, 05 Apr 2024 07:24:10 +0000
Message-ID: <301317.c2039131473@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317#issuecomment-2039131473
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, new packages have to go into `by-name`. You can have a look at [the output of "check pkgs/by-name"](https://github.com/NixOS/nixpkgs/actions/runs/8560091742/job/23458277508?pr=301317), it tells you pretty clearly how to do this.
