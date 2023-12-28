From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Thu, 28 Dec 2023 01:22:11 +0000
Message-ID: <271342.c1870733060@nixpkgs.nixlore.dev>
In-Reply-To: <271342@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#issuecomment-1870733060
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, got it! `monitor_cpu` wasn't patched, so it wouldn't accept Phoenix CPUs.
