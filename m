From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.oxygen: fix build
Date: Fri, 01 Mar 2024 06:58:56 +0000
Message-ID: <292377.c1972617314@nixpkgs.nixlore.dev>
In-Reply-To: <292377@nixpkgs.nixlore.dev>
References: <292377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292377#issuecomment-1972617314
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still qt5 references leaking into the main output. Can you take a look at why?
