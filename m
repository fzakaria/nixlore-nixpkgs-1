From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: Incorrect profile directory
Date: Tue, 06 May 2025 22:02:38 +0000
Message-ID: <404763.c2856216009@nixpkgs.nixlore.dev>
In-Reply-To: <404763@nixpkgs.nixlore.dev>
References: <404763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404763#issuecomment-2856216009
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick fix for those who are running into the same problem is to run `ln -sf ~/.librewolf ~/.mozilla/librewolf`
