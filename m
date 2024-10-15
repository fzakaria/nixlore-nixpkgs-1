From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc: wrong PYTHONPATH
Date: Tue, 15 Oct 2024 02:58:28 +0000
Message-ID: <348354.c2412715501@nixpkgs.nixlore.dev>
In-Reply-To: <348354@nixpkgs.nixlore.dev>
References: <348354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348354#issuecomment-2412715501
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need a recent-ish nixos unstable for this to work, the python package was added recently in 05a7a89754284d320157e6c0325e4d8442dbd35b and this was not backported to 24.05
