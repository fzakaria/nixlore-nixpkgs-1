From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-09-15
Date: Sun, 08 Sep 2024 13:25:43 +0000
Message-ID: <335482.c2336686091@nixpkgs.nixlore.dev>
In-Reply-To: <335482@nixpkgs.nixlore.dev>
References: <335482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335482#issuecomment-2336686091
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=b1d288d9c3c5ca28df062214656a59cf7ee370e0
 renames cros_ec_command to cros_ec_cmd that is used by the kmod,

so versions before 6.1 will not build since they use the old function name
