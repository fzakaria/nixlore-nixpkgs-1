From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Mon, 27 Jan 2025 01:41:43 +0000
Message-ID: <363336.c2614707327@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2614707327
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I might have found a way to fix this. Had the same issue with another user-level service. Deleting the service from ```~/.config/systemd/user/``` fixed it. Willing to bet it would work with this one too.
