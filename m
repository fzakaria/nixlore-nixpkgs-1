From: "carrotIndustries" <carrotIndustries@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbkvm: 0.1.0 -> 0.2.0
Date: Sun, 05 Jan 2025 14:06:06 +0000
Message-ID: <371137.c2571638484@nixpkgs.nixlore.dev>
In-Reply-To: <371137@nixpkgs.nixlore.dev>
References: <371137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371137#issuecomment-2571638484
X-GitHub-Login: carrotIndustries
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, there now is the `udevrulesdir` meson option, so you should be able to remove manually copying udev rules.
