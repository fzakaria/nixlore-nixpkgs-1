From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-cxx: init at 2.6.1
Date: Tue, 23 Dec 2025 16:59:58 +0000
Message-ID: <417589.c3687338157@nixpkgs.nixlore.dev>
In-Reply-To: <417589@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589#issuecomment-3687338157
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in addition to ideally. The maintenance overhead should be minimal and execution time is a non-issue as hydra builds everything for us.

also, it looks like you'll need to run `nix fmt` on your definition
