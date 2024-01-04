From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Thu, 04 Jan 2024 10:48:03 +0000
Message-ID: <272501.c1876887485@nixpkgs.nixlore.dev>
In-Reply-To: <272501@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#issuecomment-1876887485
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this and it works for me.

The rd-server data (database, keys) are stored in /var/lib/rustdesk.

I bind-mount them to /data/rustdesk, so it won't get wiped on my setup upon reboot.
