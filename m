From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-user: add options to enable/modify PATH
Date: Mon, 23 Jun 2025 13:38:54 +0000
Message-ID: <416896.c2996542498@nixpkgs.nixlore.dev>
In-Reply-To: <416896@nixpkgs.nixlore.dev>
References: <416896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416896#issuecomment-2996542498
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is bad, you want to call `systemctl import-environment` from your session startup instead.
