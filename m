From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: use DynamicUser
Date: Wed, 17 Apr 2024 09:58:13 +0000
Message-ID: <283298.c2060875739@nixpkgs.nixlore.dev>
In-Reply-To: <283298@nixpkgs.nixlore.dev>
References: <283298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283298#issuecomment-2060875739
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This apparently changes the state dir to /var/lib/private/rustdesk, is it a problem for users who already have data there (the keys!)? Some care might be necessary to move the files to the new location upon start-up.

systemd moves the state dir automatically
