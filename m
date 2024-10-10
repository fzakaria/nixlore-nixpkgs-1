From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: add storageLocation setting
Date: Thu, 10 Oct 2024 08:56:58 +0000
Message-ID: <347597.c2404506703@nixpkgs.nixlore.dev>
In-Reply-To: <347597@nixpkgs.nixlore.dev>
References: <347597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347597#issuecomment-2404506703
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd service has DynamicUser on, so it's not likely to be able to write outside the state directory. What's your usecase for this?
