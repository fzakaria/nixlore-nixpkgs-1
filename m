From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] grpc: add coments about updating related python packages for compatibility
Date: Wed, 16 Oct 2024 17:15:54 +0000
Message-ID: <349050.c2417443428@nixpkgs.nixlore.dev>
In-Reply-To: <349050@nixpkgs.nixlore.dev>
References: <349050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349050#issuecomment-2417443428
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest, actually upgrading all grpc python packages at once.

Sounds like a wise thing to do. I added the python packages you mentioned to the comment and disabled auto updates for them as well as the main grpc package. Looking at the logs, r-ryantm cannot update it ultimately anyway  (e.g. [here](https://r.ryantm.com/log/grpc/2024-10-05.log)).
