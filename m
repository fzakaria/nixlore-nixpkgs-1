From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: init at 0.106.1
Date: Wed, 02 Jul 2025 11:02:41 +0000
Message-ID: <419914.c3027431601@nixpkgs.nixlore.dev>
In-Reply-To: <419914@nixpkgs.nixlore.dev>
References: <419914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419914#issuecomment-3027431601
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, this is easily fixed by re-running the job (which I just triggered). We're aware of that failure mode already (#413239), but haven't been able to fix it, yet.
