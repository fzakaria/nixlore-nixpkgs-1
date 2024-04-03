From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parquet-tools: 0.2.14 -> 0.2.16
Date: Wed, 03 Apr 2024 12:08:46 +0000
Message-ID: <301034.c2034405600@nixpkgs.nixlore.dev>
In-Reply-To: <301034@nixpkgs.nixlore.dev>
References: <301034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301034#issuecomment-2034405600
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  preCheck = ''
    export PATH=$out/bin:$PATH
  '';
