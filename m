From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpicam-apps: init at 1.4.1
Date: Sat, 24 Feb 2024 02:24:09 +0000
Message-ID: <281803.c1962220119@nixpkgs.nixlore.dev>
In-Reply-To: <281803@nixpkgs.nixlore.dev>
References: <281803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281803#issuecomment-1962220119
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build because it depends on libcamera patches that haven't accepted upstream: https://patchwork.libcamera.org/cover/19501/. They expect you to use the RPi fork: https://github.com/raspberrypi/libcamera
