From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capslock: init at 0.1.1
Date: Fri, 15 Mar 2024 14:17:33 +0000
Message-ID: <278968.r1939077844@nixpkgs.nixlore.dev>
In-Reply-To: <278968@nixpkgs.nixlore.dev>
References: <278968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278968#pullrequestreview-1939077844
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program doesn't work if their is no go binary in your path, I guess this is fine in this case because you want capslock to use the same go version you have locally and not some go version from nixpkgs, if so would you mind adding a comment in the package so it's clear to other people?
