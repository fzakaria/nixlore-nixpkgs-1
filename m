From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Mon, 04 Nov 2024 05:31:41 +0000
Message-ID: <351647.c2453856197@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2453856197
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gepbird,
I did the `sudo chmod 777 /var/lib/pentablet/conf/xppen` command and importing now works correctly. I tested by exporting my current config, reseting everything back to default, restarting the app and importing the file. I saved it and restarted the app again and it persisted.
