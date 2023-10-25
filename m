From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: Late cleanup
Date: Wed, 25 Oct 2023 09:10:41 +0000
Message-ID: <261862.c1778839571@nixpkgs.nixlore.dev>
In-Reply-To: <261862@nixpkgs.nixlore.dev>
References: <261862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261862#issuecomment-1778839571
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've experienced build issues on aarch64-linux without this patch as pip is trying to be a smartass even when it has no network connectivity, please merge this.
