From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Mon, 25 Nov 2024 02:00:14 +0000
Message-ID: <357480.c2496521214@nixpkgs.nixlore.dev>
In-Reply-To: <357480@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#issuecomment-2496521214
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to need a module to go with it before inclusion, as the binaries are basically useless without certain things like the config file being present in /etc. Haven't used this before though, so we'll see how it goes 😆
