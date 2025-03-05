From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Enable systemd-firstboot
Date: Wed, 05 Mar 2025 15:51:13 +0000
Message-ID: <387265.r2661595866@nixpkgs.nixlore.dev>
In-Reply-To: <387265@nixpkgs.nixlore.dev>
References: <387265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387265#pullrequestreview-2661595866
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks right, shouldn't be any behavior difference unless we actually run the firstboot programs, which we won't do by default.

Reviewed-by: jmbaur <jmbaur@users.noreply.github.com>
