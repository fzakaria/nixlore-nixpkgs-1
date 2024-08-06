From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/zapret: init
Date: Tue, 06 Aug 2024 19:38:48 +0000
Message-ID: <327903.c2272012379@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903#issuecomment-2272012379
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think every way to implement it now would be nasty. The only clean way is for bol-van to allow changing these files' location. I'm not an expert but I think configuration files should be separate from program's files.
