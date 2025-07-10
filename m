From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lima: failed to find lima-guestagent on macOS after 1.1.1
Date: Thu, 10 Jul 2025 02:17:49 +0000
Message-ID: <419596.c3055045265@nixpkgs.nixlore.dev>
In-Reply-To: <419596@nixpkgs.nixlore.dev>
References: <419596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419596#issuecomment-3055045265
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/423273 has been merged, and I wrote a workaround in https://github.com/NixOS/nixpkgs/pull/423273#issuecomment-3054969999 🙇 

---

Please keep this issue focused on the original topic 🙏 : `not found host's guestagent on nix-darwin`. Create a new issue if needed.

* **This issue**: It concerns the lookup problem for all agents (host and additional) in Lima. It relates to changes in upstream v1.1.1 (see lima-vm/lima#3566) and is expected to be fixed in v1.2.0 or later, thanks to https://github.com/lima-vm/lima/pull/3621 and https://github.com/lima-vm/lima/pull/3654.
* **Colima Warnings**: These seem to be only for additional agents. Simply updating the Lima package will not fix this. For other questions about this workaround or topic, please post them on  https://github.com/NixOS/nixpkgs/pull/423273.
