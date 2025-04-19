From: "HiImKobeAnd" <HiImKobeAnd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Readeck: Service fails when trying to open config file
Date: Sat, 19 Apr 2025 11:12:35 +0000
Message-ID: <400044.c2816662439@nixpkgs.nixlore.dev>
In-Reply-To: <400044@nixpkgs.nixlore.dev>
References: <400044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400044#issuecomment-2816662439
X-GitHub-Login: HiImKobeAnd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I see your config ? I think the problem here is that `readeck` needs READECK_SECRET_KEY to be set. If not, it will generate it itself and try to write it in the config file, which is not possible.

I have not set READECK_SECRET_KEY sounds like that's it.

`
services.readeck = {
  enable = true;
  settings = {
    server.port = 8160;
  };
};
`
