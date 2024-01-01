From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 01 Jan 2024 14:09:37 +0000
Message-ID: <277661.c1873343435@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#issuecomment-1873343435
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udev rules are not installed properly. Also mind that you have to reload them or reboot for them to work.

The udev rules do two things now for hhd: fix the hidraw issue and disable the accelerometer for screen orientation (which causes issues).

What you are experiencing is a symptom of the rules not being installed.
