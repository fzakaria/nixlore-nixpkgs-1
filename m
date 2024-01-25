From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-osd-device-activation: a systemd service to trigger underlying LVM device activation
Date: Thu, 25 Jan 2024 14:02:46 +0000
Message-ID: <281924.c1910279390@nixpkgs.nixlore.dev>
In-Reply-To: <281924@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924#issuecomment-1910279390
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't think there's a certain urgency to land this right now, especially considering even ceph itself doesn't build on the current channel ;-) I'd prefer to stay more in line with how it looks like on other distros, so yeah, let's try that approach first.
