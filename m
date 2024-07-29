From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tempita: drop nose dependency
Date: Mon, 29 Jul 2024 12:50:10 +0000
Message-ID: <330004.c2255847154@nixpkgs.nixlore.dev>
In-Reply-To: <330004@nixpkgs.nixlore.dev>
References: <330004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330004#issuecomment-2255847154
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- sqlalchemy-migrate has been marked broken ever since we moved to 3.11 898955e233518dee4d5fa0ca54d3fee59060ff29
- qtwebkit was marked vulnerable in 2022/11 a505704e8f6c136ab015243c2807e39e012217d7
- openlp hasn't been updated once since it was introduced in 2020

I think it is safe to remove, since nobody cared about its dependency chain being broken and vulnerable.
