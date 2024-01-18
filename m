From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: Disable network access
Date: Thu, 18 Jan 2024 07:19:48 +0000
Message-ID: <281529.c1897932640@nixpkgs.nixlore.dev>
In-Reply-To: <281529@nixpkgs.nixlore.dev>
References: <281529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281529#issuecomment-1897932640
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://nixos.wiki/wiki/Systemd_Hardening, https://github.com/NixOS/nixpkgs/pull/208751/files, https://github.com/mautrix/docs/pull/18/files are good examples of which settings to be set to true. Would it be acceptable if I apply all the hardening in https://github.com/NixOS/nixpkgs/pull/208751/files ? Maybe if there could be a way to specify it concisely, that can be easily specified in other service files?
