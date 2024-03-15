From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: remove hardcoded ntp servers
Date: Fri, 15 Mar 2024 16:04:05 +0000
Message-ID: <295927.c1999977386@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927#issuecomment-1999977386
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then please ship this change to `mesonFlagsArray` in a local override to `systemd.package` on these systems, rather than setting `withFallbackNtpServers = false` there.
