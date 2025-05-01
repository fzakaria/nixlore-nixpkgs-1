From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtabmap: 0.21.4.1 -> 0.21.13
Date: Thu, 01 May 2025 07:08:15 +0000
Message-ID: <403078.c2844231885@nixpkgs.nixlore.dev>
In-Reply-To: <403078@nixpkgs.nixlore.dev>
References: <403078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403078#issuecomment-2844231885
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored the whole definition.

Enabled `librealsense` now it does not error due to the missing header.

Also enabled the `libpointmatcher` that has some additional deps. Not sure what you meant by the ABI issue.
