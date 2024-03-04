From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Mon, 04 Mar 2024 03:33:05 +0000
Message-ID: <292873.c1975637027@nixpkgs.nixlore.dev>
In-Reply-To: <292873@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#issuecomment-1975637027
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the purpose of the modelDownload config? I didn't explicitly run tabby download, it just downloaded it automatically.

Yep, I can remove this extra configuration. I started using tabby before June 1, 2023 when they added this commit[1], didn't realize

[1] https://github.com/TabbyML/tabby/commit/ca077a34039a9e7bfe0de036802772d673b4b4e7
