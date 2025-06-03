From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Tue, 03 Jun 2025 09:08:26 +0000
Message-ID: <394838.c2934267652@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-2934267652
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have. Only thing mentioned in there of mine is a systemd service I wrote, that calls a cleanup shellscript, which in turn has no direct python dependency, but has devpi-client in it's inputs. But yeah, displaying the entire messages would have helped and everything else is probably out of scope here.
