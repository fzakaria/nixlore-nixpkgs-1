From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop-notifications: init at 1.2.11
Date: Sat, 14 Jun 2025 03:12:08 +0000
Message-ID: <416331.c2972192636@nixpkgs.nixlore.dev>
In-Reply-To: <416331@nixpkgs.nixlore.dev>
References: <416331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416331#issuecomment-2972192636
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so the problem was building it sandboxed for darwin. While it works, I do not know how to specify that in the package. Is there anything I have to do to specify that this can not be built sandboxed?
