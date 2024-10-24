From: "cofob" <cofob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: init at 8.2.6
Date: Thu, 24 Oct 2024 13:52:11 +0000
Message-ID: <348351.r2392637154@nixpkgs.nixlore.dev>
In-Reply-To: <348351@nixpkgs.nixlore.dev>
References: <348351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348351#pullrequestreview-2392637154
X-GitHub-Login: cofob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package builds and runs correctly on `aarch64-darwin` (but I only tested the basic startup of the binary, I didn't test the functionality), so it may be worth expanding the list of supported systems in the package.

Reviewed-by: cofob <cofob@users.noreply.github.com>
