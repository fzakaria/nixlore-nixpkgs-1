From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustic: `No such file or directory` since latest PR
Date: Tue, 20 Aug 2024 07:50:42 +0000
Message-ID: <336013.c2298200450@nixpkgs.nixlore.dev>
In-Reply-To: <336013@nixpkgs.nixlore.dev>
References: <336013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336013#issuecomment-2298200450
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, rustic now forces the use of lists in the config file if you want to enter multiple values. So far, it accepted my string with multiple directories.
