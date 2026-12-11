From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 12:56:32 +0000
Message-ID: <600240.c7621172050@nixpkgs.nixlore.dev>
In-Reply-To: <600240@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#issuecomment-7621172050
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package has a dependency on systemd. However, in its current form, it will build in a systemd-free environment—only to end up being non-functional. That is not acceptable.

Please do not block changes under this reason. Until there's an official stance or policy, no contributor can be forced to support systemd-less packages and that's certainly not a way to ask it. @NixOS/nixpkgs-core is currently reviewing the topic of modular services and packages for new init.
