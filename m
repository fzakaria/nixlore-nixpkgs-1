From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add withLogTrace option
Date: Mon, 27 Nov 2023 22:13:30 +0000
Message-ID: <262952.c1828708877@nixpkgs.nixlore.dev>
In-Reply-To: <262952@nixpkgs.nixlore.dev>
References: <262952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262952#issuecomment-1828708877
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is doing more than systemd.log_level=debug on the cmdline.
> This causes LOG_TRACE to be defined, which then definess log_trace* functions actually doing logging.
