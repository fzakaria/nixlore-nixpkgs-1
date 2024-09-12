From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lnd: 0.17.5 -> 0.18.3
Date: Thu, 12 Sep 2024 22:30:33 +0000
Message-ID: <341462.c2347352891@nixpkgs.nixlore.dev>
In-Reply-To: <341462@nixpkgs.nixlore.dev>
References: <341462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341462#issuecomment-2347352891
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, thinking about this more. Maybe we want to keep stable on 0.17.5 since 0.18.x uses a new database format which needs migration.
