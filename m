From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pve-tool: init at 0.1.2
Date: Tue, 24 Jun 2025 20:04:36 +0000
Message-ID: <415563.c3001714022@nixpkgs.nixlore.dev>
In-Reply-To: <415563@nixpkgs.nixlore.dev>
References: <415563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415563#issuecomment-3001714022
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While my voice probably does not carry much weight, I agree with Gaetan. I really like this tool and think it is a great idea, but he is right that it may end up unmaintained (please note that this is not a sleight against you @liberodark .) Rust applications are also quite expensive to build and are not necessarily worth it to package when there is only one user. If you would like to use this in your own system configuration, simply add a flake.nix to the repo and include it in your system inputs. You could even cache the binary with cachix.
