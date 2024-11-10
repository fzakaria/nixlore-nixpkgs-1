From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Sun, 10 Nov 2024 18:08:53 +0000
Message-ID: <350645.c2466831282@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#issuecomment-2466831282
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pdsadmin` is generally quite annoying because it needs environment variables from systemd to run correctly, let me see if we can generate a wrapper derived from settings
