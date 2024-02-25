From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] mlflow: 2.7.0 -> 2.12.1
Date: Sun, 25 Feb 2024 18:53:30 +0000
Message-ID: <289835.c1963028273@nixpkgs.nixlore.dev>
In-Reply-To: <289835@nixpkgs.nixlore.dev>
References: <289835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289835#issuecomment-1963028273
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the python package update would bring breakage, but we could instead restrict update to only apply to mlflow-server.
